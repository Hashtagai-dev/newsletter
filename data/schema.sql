-- newsletter: PostgreSQL 16 reference schema.
CREATE EXTENSION IF NOT EXISTS citext;

CREATE OR REPLACE FUNCTION gen_uuid_v7() RETURNS uuid AS $$
  SELECT encode(set_bit(set_bit(overlay(uuid_send(gen_random_uuid()) PLACING
    substring(int8send(floor(extract(epoch FROM clock_timestamp()) * 1000)::bigint) FROM 3)
    FROM 1 FOR 6), 52, 1), 53, 1), 'hex')::uuid;
$$ LANGUAGE sql VOLATILE;

CREATE TABLE lists (
  id          uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  name        text NOT NULL UNIQUE,
  description text,
  optin       text NOT NULL DEFAULT 'double' CHECK (optin IN ('single','double')),
  is_public   boolean NOT NULL DEFAULT true
);

CREATE TABLE subscribers (
  id          uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  email       citext NOT NULL UNIQUE CHECK (email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  name        text,
  attributes  jsonb NOT NULL DEFAULT '{}',
  status      text NOT NULL DEFAULT 'active' CHECK (status IN ('active','blocklisted')),
  created_at  timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX subscribers_attributes_idx ON subscribers USING gin (attributes jsonb_path_ops);

CREATE TABLE subscriptions (
  subscriber_id    uuid NOT NULL REFERENCES subscribers(id) ON DELETE CASCADE,
  list_id          uuid NOT NULL REFERENCES lists(id) ON DELETE CASCADE,
  status           text NOT NULL DEFAULT 'unconfirmed' CHECK (status IN ('unconfirmed','confirmed','unsubscribed')),
  created_at       timestamptz NOT NULL DEFAULT now(),
  confirmed_at     timestamptz,
  unsubscribed_at  timestamptz,
  PRIMARY KEY (subscriber_id, list_id),
  CHECK (status <> 'confirmed' OR confirmed_at IS NOT NULL),
  CHECK (status <> 'unsubscribed' OR unsubscribed_at IS NOT NULL)
);
CREATE INDEX subscriptions_list_idx ON subscriptions (list_id, status);

CREATE TABLE consent_records (
  id             bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  subscriber_id  uuid NOT NULL REFERENCES subscribers(id) ON DELETE CASCADE,
  list_id        uuid REFERENCES lists(id) ON DELETE SET NULL,
  action         text NOT NULL CHECK (action IN ('subscribed','confirmed','unsubscribed','imported')),
  source         text NOT NULL,             -- "form:<id>", "import:<file>", "api:<key id>"
  text_version   text,
  ip_country     char(2),
  at             timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE suppressions (
  email   citext PRIMARY KEY,
  reason  text NOT NULL CHECK (reason IN ('hard_bounce','complaint','repeated_soft_bounce','unsubscribed','manual','erased')),
  at      timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE templates (
  id    uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  name  text NOT NULL,
  body  text NOT NULL CHECK (body LIKE '%{{ content }}%')
);

CREATE TABLE segments (
  id     uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  name   text NOT NULL,
  rules  jsonb NOT NULL                    -- { "all": [ { "attribute": "city", "op": "eq", "value": "Lisbon" }, { "event": "opened", "within_days": 30 } ] }
);

CREATE TABLE campaigns (
  id            uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  name          text NOT NULL,
  subject       text NOT NULL CHECK (subject !~ '[\r\n]'),
  preheader     text,
  from_name     text NOT NULL,
  from_email    citext NOT NULL,
  content_type  text NOT NULL DEFAULT 'blocks' CHECK (content_type IN ('blocks','markdown','html')),
  body          text NOT NULL,
  template_id   uuid REFERENCES templates(id) ON DELETE SET NULL,
  segment_id    uuid REFERENCES segments(id) ON DELETE SET NULL,
  status        text NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','scheduled','sending','paused','sent','cancelled')),
  send_at       timestamptz,
  started_at    timestamptz,
  finished_at   timestamptz,
  pause_reason  text,
  CHECK (status <> 'scheduled' OR send_at IS NOT NULL)
);

CREATE TABLE campaign_lists (
  campaign_id  uuid NOT NULL REFERENCES campaigns(id) ON DELETE CASCADE,
  list_id      uuid NOT NULL REFERENCES lists(id) ON DELETE CASCADE,
  PRIMARY KEY (campaign_id, list_id)
);

-- One row per campaign × subscriber: the guarantee that nobody gets the same campaign twice.
CREATE TABLE campaign_sends (
  id                   uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  campaign_id          uuid NOT NULL REFERENCES campaigns(id) ON DELETE CASCADE,
  subscriber_id        uuid NOT NULL REFERENCES subscribers(id) ON DELETE CASCADE,
  status               text NOT NULL DEFAULT 'queued' CHECK (status IN ('queued','sending','sent','failed','skipped')),
  attempts             int NOT NULL DEFAULT 0,
  leased_until         timestamptz,
  provider_message_id  text,
  sent_at              timestamptz,
  error                text,
  UNIQUE (campaign_id, subscriber_id)
);
CREATE INDEX campaign_sends_queue_idx ON campaign_sends (campaign_id, status) WHERE status IN ('queued','sending');

-- Step 1: everyone eligible right now (confirmed in any target list, active, not suppressed). Idempotent.
CREATE OR REPLACE FUNCTION materialize_sends(p_campaign uuid) RETURNS bigint AS $$
  WITH inserted AS (
    INSERT INTO campaign_sends (campaign_id, subscriber_id)
    SELECT DISTINCT p_campaign, s.id
      FROM campaign_lists cl
      JOIN subscriptions sub ON sub.list_id = cl.list_id AND sub.status = 'confirmed'
      JOIN subscribers s ON s.id = sub.subscriber_id AND s.status = 'active'
     WHERE cl.campaign_id = p_campaign
       AND NOT EXISTS (SELECT 1 FROM suppressions x WHERE x.email = s.email)
    ON CONFLICT (campaign_id, subscriber_id) DO NOTHING
    RETURNING 1)
  SELECT count(*) FROM inserted;
$$ LANGUAGE sql;

-- Step 2: each worker claims a batch. Expired leases (crashed workers) are claimable again.
CREATE OR REPLACE FUNCTION claim_send_batch(p_campaign uuid, p_size int, p_lease interval DEFAULT '10 minutes')
RETURNS SETOF campaign_sends AS $$
  UPDATE campaign_sends cs
     SET status = 'sending', attempts = cs.attempts + 1, leased_until = now() + p_lease
   WHERE cs.id IN (
     SELECT id FROM campaign_sends
      WHERE campaign_id = p_campaign
        AND (status = 'queued' OR (status = 'sending' AND leased_until < now()))
        AND (SELECT status FROM campaigns WHERE id = p_campaign) = 'sending'
      ORDER BY id
      LIMIT p_size
      FOR UPDATE SKIP LOCKED)
  RETURNING cs.*;
$$ LANGUAGE sql;

CREATE TABLE campaign_links (
  id           uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  campaign_id  uuid NOT NULL REFERENCES campaigns(id) ON DELETE CASCADE,
  url          text NOT NULL,
  UNIQUE (campaign_id, url)
);

CREATE TABLE engagement_events (
  id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  send_id    uuid NOT NULL REFERENCES campaign_sends(id) ON DELETE CASCADE,
  type       text NOT NULL CHECK (type IN ('open','click')),
  link_id    uuid REFERENCES campaign_links(id) ON DELETE CASCADE,
  at         timestamptz NOT NULL DEFAULT now(),
  CHECK ((type = 'click') = (link_id IS NOT NULL))
);
CREATE INDEX engagement_events_send_idx ON engagement_events (send_id, type);

CREATE TABLE delivery_events (
  id                   bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  provider_message_id  text,
  email                citext NOT NULL,
  type                 text NOT NULL CHECK (type IN ('delivered','bounce','complaint','unsubscribe')),
  bounce_type          text CHECK (bounce_type IN ('hard','soft')),
  smtp_code            text,
  at                   timestamptz NOT NULL,
  raw                  jsonb
);

-- Campaign report in one query.
CREATE OR REPLACE VIEW campaign_stats AS
SELECT c.id AS campaign_id,
       count(cs.*) AS total,
       count(*) FILTER (WHERE cs.status = 'sent') AS sent,
       count(*) FILTER (WHERE cs.status = 'failed') AS failed,
       count(DISTINCT e.send_id) FILTER (WHERE e.type = 'open') AS unique_opens,
       count(DISTINCT e.send_id) FILTER (WHERE e.type = 'click') AS unique_clicks
  FROM campaigns c
  LEFT JOIN campaign_sends cs ON cs.campaign_id = c.id
  LEFT JOIN engagement_events e ON e.send_id = cs.id
 GROUP BY c.id;
