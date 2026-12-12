# Blueprint: newsletter

A tool to grow an audience and email it:
- **subscribers** with custom attributes, **lists** (public/private), **double opt-in**,
  signup forms and an API;
- **segments** ("city = Lisbon and opened in the last 30 days");
- a **block editor** for responsive emails (or Markdown / raw HTML), **templates**, merge tags
  with fallbacks, preview and test sends;
- **campaigns**: send now or schedule, to lists and segments, **fast and never twice**;
- **one-click unsubscribe**, a preferences page, **suppression** of bounces and complaints;
- **stats**: delivered, opens (approximate), clicks, unsubscribes, bounces;
- **automations** (welcome series, drip) and **transactional** emails through the same
  pipeline;
- a public **archive** of past issues.

> **You are the agent.** Read `start/how-to-work.md` once. It says how to read this Blueprint
> without wasting tokens, what you may decide alone and how to verify.

## Start here

| The request is… | Read, in this order |
|---|---|
| **A new newsletter platform** | `start/questionnaire.md` (ask) → `start/spec-driven.md` → `start/stack.md` → `architecture/` → `skeleton/README.md` → `data/` → `api/` → `backend/` → `frontend/` |
| Sending campaigns fast and once | `architecture/decisions/001-sending.md` → `data/schema.sql` (`claim_send_batch`) |
| Deliverability: SPF, DKIM, DMARC, unsubscribe | `architecture/decisions/002-deliverability.md` |
| Merge tags, rendering | `backend/modules/campaigns/examples/render-email.ts` |
| Bounces, complaints, suppression | `backend/modules/deliverability/examples/bounces.ts` |
| Consent, double opt-in, GDPR | `architecture/security.md` |
| The email editor | `frontend/email-editor.md` |

Always read `architecture/overview.md` and `architecture/anti-patterns.md` first.

## Map

```
newsletter/
├── start/          how to work · questionnaire · stack choices · spec-driven process
├── architecture/   overview · anti-patterns · security · references · decisions/
├── data/           data model + PostgreSQL schema
├── api/            endpoints
├── backend/        module structure · one README per module · examples of the hard parts
├── frontend/       screens with their components and states · design
├── infra/          processes, environments, deploy
├── skeleton/       the folder tree of the project you will create, with a README per folder
├── guides/         shared engineering guides (UI states, queues, data fetching, components…)
├── skills/         tasks the agent can run (installed into .claude/skills)
└── workflows/      new project · launch checklist
```

## Non-negotiable rules

1. **Each subscriber receives a campaign at most once:** a unique `(campaign, subscriber)` send row is written before the provider call.
2. **Consent is recorded:** source, time, IP country and the opt-in confirmation; unconfirmed subscribers never get campaigns.
3. **Every bulk email has one-click unsubscribe headers and a visible link;** unsubscribing is instant and without login.
4. **Suppression is global and sticky:** hard bounces, complaints and unsubscribes are never emailed again by any campaign.
5. **Merge tag values are escaped;** subjects can't inject headers.
6. **Sending respects the provider's rate limit** and pauses itself when bounce or complaint rates spike.
7. **Every screen has loading, empty, error and content states** (`guides/ui-states.md`).
8. **Componentize every screen and write human-readable code** (`guides/components.md`):
   - a page composes;
   - repeated items and named UI concepts are components;
   - full names, small functions, no clever one-liners.
9. **If no stack is requested**, use the defaults in `start/stack.md`.
