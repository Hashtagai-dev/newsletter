# features/

| Folder | Routes | Owns |
|---|---|---|
| `dashboard/` | `/` | Growth, recent campaigns, health |
| `subscribers/` | `/subscribers` | Search, import, profile |
| `lists/` | `/lists` | Lists and forms |
| `segments/` | `/segments` | Rule-based segments |
| `campaigns/` | `/campaigns` | Write, schedule, send, stats |
| `templates/` | `/templates` | Email templates |
| `automations/` | `/automations` | Welcome series, drips |
| `settings/` | `/settings/*` | Sending domain, provider, team |
| `public/` | `/subscribe/:list`, `/confirm/:token`, `/preferences/:token`, `/archive` | Pages for subscribers |

Each feature has:
- `<feature>.routes.ts`;
- `pages/` (routed screens: data + four states);
- `components/` (presentational);
- `<feature>.service.ts`.

A feature never imports another feature.
