# infra/

General rules are in `guides/deploy.md`.

| Process | Notes |
|---|---|
| `web` | Admin SPA + server-rendered public pages |
| `api` | REST + webhooks + tracking endpoints (tracking can be a separate small service on its own subdomain) |
| `worker` | Dispatch (scale by processes for large campaigns), automations, imports, rollups |

- **Local:** `docker compose` with `postgres:16` and `mailpit` (catches all emails); the
  provider in sandbox mode for the webhooks (or a simulator script).
- **DNS:** the sending domain records (SPF, DKIM, DMARC, return-path), the tracking subdomain
  with TLS.
- **Secrets:** the provider keys, the HMAC secret for the link tokens.
- **Monitoring:**
  - the send rate;
  - the queue depth per campaign;
  - the provider errors;
  - the bounce/complaint rates (alerts at 2 % / 0.08 %);
  - the webhook lag.
- **Backups:** point-in-time recovery; the consent records must survive restores.
