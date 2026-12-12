# dispatch module

**Owns:** `campaign_sends`. See `decisions/001-sending.md`.

- **Scheduler** (every minute): `scheduled` campaigns with `send_at <= now()` → `sending` + `materialize_sends`.
- **Workers:** loop `claim_send_batch` → for each: the suppression check, `renderEmail`, the rate token, `provider.send` (idempotency key = the send id), mark the result.
- **Every 1,000:** `shouldPause` (`bounces.ts`) → pause with the reason.
- **Finish** when nothing is claimable and nothing is `sending`.
