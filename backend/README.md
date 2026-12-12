# backend/

**Read when:** building the API or the worker.

```
apps/api/src/modules/
├── subscribers/  lists/  segments/  imports/
├── templates/  campaigns/      preflight, schedule, state changes
├── dispatch/                   materialize + workers + rate limiter (worker app)
├── deliverability/             provider webhooks, suppression, domain checks
├── tracking/                   pixel, click redirect, unsubscribe, preferences
├── automations/                triggers (subscribed, attribute changed, event), steps (wait, send, condition)
└── public/                     subscribe, confirm, archive
packages/email-render/          blocks → MJML → HTML; HTML → text; fillTags; link rewriting
```

## Examples (the hard parts; type-checked and tested)

| File | Shows |
|---|---|
| `modules/campaigns/examples/render-email.ts` | Merge tags with fallbacks and escaping, unknown tags, RFC 8058 headers |
| `modules/deliverability/examples/bounces.ts` | Bounce/complaint → suppression; campaign auto-pause thresholds |
| `../data/schema.sql` | `materialize_sends`, `claim_send_batch` (SKIP LOCKED + leases), `campaign_stats` |
