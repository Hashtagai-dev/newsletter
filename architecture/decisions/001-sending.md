# 001: Sending a campaign fast and exactly once

**Status:** accepted

1. **Materialize** (when the campaign starts):
   - `INSERT INTO campaign_sends (campaign_id, subscriber_id) SELECT …` for the confirmed
     subscribers of the target lists who are not suppressed and match the segment;
   - `ON CONFLICT DO NOTHING`;
   - done in chunks of 50,000 by subscriber id so it doesn't lock for long.
2. **Dispatch workers** (N in parallel):
   - `claim_send_batch(campaign, 200)` (`data/schema.sql`): marks rows `sending` with
     `FOR UPDATE SKIP LOCKED` and a lease time.
3. **For each row:**
   1. Re-check the suppression.
   2. Render (`examples/render-email.ts`).
   3. Wait for the rate-limit token.
   4. Call the provider with an **idempotency key = send id** (when the provider supports it).
   5. Mark `sent` with the provider message id, or `failed` with the error (retry up to 3 times
      for temporary errors).
4. **Leases:** rows stuck in `sending` for longer than 10 minutes (a crashed worker) go back to
   `queued`. The provider idempotency key (or the message id lookup) prevents the double send.
5. **Pause / cancel:**
   - the workers stop claiming;
   - cancel marks the remaining `queued` rows `skipped`.
6. **Done** when no `queued`/`sending` rows remain → the campaign is `sent`; the stats roll up.

**Speed:** with SES at 200 emails/s, 1 M subscribers ≈ 1.5 h. The rate is a setting per
provider; the workers share a token bucket in Postgres or Redis.
