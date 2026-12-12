# <Product name>

<One sentence: who sends newsletters to whom.>

## Run locally

```bash
pnpm install
docker compose -f infra/docker-compose.yml up -d
pnpm db:migrate && pnpm db:seed
pnpm dev
```

## Map

| Folder | What it is |
|---|---|
| `apps/web` | Admin app and public pages |
| `apps/api` | REST API |
| `apps/worker` | Sending, automations, imports, provider webhooks |
| `packages/email-render` | Email rendering and merge tags |
| `specs/` | What we build and why |

Each folder has its own README. Read it before changing that folder.

## Rules

- Each subscriber gets a campaign at most once.
- Consent recorded; only confirmed subscribers get campaigns.
- One-click unsubscribe on every bulk email.
- Suppression global and sticky.
- Pages compose components. Every screen has loading, empty, error and content states.
