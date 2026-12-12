# skeleton/

The folder tree of the **project you will create**, with the README of each folder at the same
path (`skeleton/apps/api/README.md` → `apps/api/README.md`). `PROJECT_README.md` becomes the
root `README.md`. Skill: `folder-readmes`.

The default stack is shown. For other stacks, keep the same folders and rules
(`start/stack.md` maps them).

```
<project>/
├── README.md                    ← PROJECT_README.md
├── apps/
│   ├── web/                     Angular 20+ (admin) + public pages (subscribe, confirm, preferences, archive)
│   │   └── src/app/
│   │       ├── core/  layout/  shared/ui/
│   │       └── features/        auth, dashboard, subscribers, lists, segments, campaigns, templates, automations, stats, settings, public
│   ├── api/                     NestJS
│   └── worker/                  campaign dispatch, automations, imports, webhooks from the provider, stats rollups
├── packages/
│   ├── email-render/            blocks → MJML → HTML + text; merge tags
│   ├── shared/
│   └── db/
├── e2e/
├── infra/
└── specs/
```
