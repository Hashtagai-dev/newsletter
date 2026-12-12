# Endpoints

## Admin API (`/api/v1`, session or API key)

| Method & path | Notes |
|---|---|
| `GET /subscribers?q=&list=&status=&segment=&cursor=` · `POST /subscribers` · `PATCH/DELETE /subscribers/:id` | `POST` requires `consent: { source, textVersion }`; `preconfirm` only for single opt-in lists |
| `POST /subscribers/:id/erase` | GDPR erasure → hashed suppression |
| `GET /subscribers/:id/export` | All the data + consent records |
| `POST /imports` | CSV + mapping + list ids + consent source → a job → the report (created, updated, skipped suppressed, invalid) |
| `GET/POST/PATCH/DELETE /lists` · `/segments` (+ `POST /segments/preview` → count + sample) · `/templates` | |
| `GET/POST/PATCH /campaigns` · `POST /campaigns/:id/test` (`{ emails }`) · `POST /campaigns/:id/schedule` (`{ sendAt }`) · `POST /campaigns/:id/send` · `/pause` · `/resume` · `/cancel` | `422 PREFLIGHT_FAILED` with the problems (unknown tags, missing unsubscribe link, no text part, unverified domain) |
| `GET /campaigns/:id/stats` · `GET /campaigns/:id/links` | |
| `POST /tx` | Transactional send: `{ template, to, data }` (same rendering, no list needed) |
| `POST /webhooks/:provider` | Provider events (signature verified) |

## Public (no login)

| Method & path | Notes |
|---|---|
| `POST /public/subscribe` | `{ email, name?, lists[], consent }` (+ captcha / honeypot); always `200` (no email enumeration) |
| `GET /confirm/:token` | Confirms → thank-you page |
| `GET /u/:token` · `POST /u/:token` | Unsubscribe page; `POST` = RFC 8058 one-click (body `List-Unsubscribe=One-Click`) |
| `GET/POST /preferences/:token` | Choose lists, update name, unsubscribe from all |
| `GET /o/:sendId.gif` | Open pixel (1×1, `no-store`) |
| `GET /c/:sendId/:linkId` | Click → 302 to the URL |
| `GET /archive` · `GET /archive/:campaignId` | Public issues (merge tags filled with fallbacks) |
