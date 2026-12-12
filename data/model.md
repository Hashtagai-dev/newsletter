# Data model

```
subscribers 1─* subscriptions *─1 lists · subscribers 1─* consent_records
segments · templates · campaigns *─* lists (campaign_lists) · campaigns 1─* campaign_sends · campaign_links 1─* link_clicks
suppressions (by email) · delivery_events · automations 1─* automation_steps · automation_runs
```

| Entity | Key fields | Rules |
|---|---|---|
| **subscribers** | `email` citext unique, `name`, `attributes` jsonb, `status` active/blocklisted, `created_at` | |
| **subscriptions** | `subscriber_id`, `list_id`, `status` unconfirmed/confirmed/unsubscribed, `confirmed_at`, `unsubscribed_at` | PK `(subscriber_id, list_id)` |
| **consent_records** | `subscriber_id`, `list_id`, `source`, `text_version`, `ip_country`, `at` | Append-only |
| **campaigns** | `subject`, `preheader`, `from_name`, `from_email`, `content_type` blocks/markdown/html, `body`, `template_id`, `segment_id`, `status`, `send_at`, `started_at`, `finished_at`, counts | |
| **campaign_sends** | `campaign_id`, `subscriber_id`, `status`, `attempts`, `leased_until`, `provider_message_id`, `sent_at`, `error` | Unique `(campaign_id, subscriber_id)` |
| **suppressions** | `email` citext PK, `reason`, `at`, `source` | Checked at materialize and send |
| **link_clicks / opens** | `send_id`, `link_id`, `at`, `user_agent_family` | |
