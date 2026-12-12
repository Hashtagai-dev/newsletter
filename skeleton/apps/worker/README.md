# apps/worker

The background job process (pg-boss by default). Same modules as the API, separate entrypoint.

**Jobs** (`src/jobs/`):
- `campaign.dispatch (claim batches → render → send)`
- `automation.tick`
- `subscribers.import (CSV)`
- `provider.webhook (bounces, complaints, deliveries)`
- `stats.rollup`
- `optin.reminder / cleanup unconfirmed (30 days)`

**Rules** (`guides/async-work.md`):
- Jobs are idempotent and receive ids, not whole objects.
- Retries with backoff, then a dead-letter state.
- No personal data in payloads or logs.
