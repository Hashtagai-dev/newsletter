# packages/email-render

| File | Does |
|---|---|
| `blocks-to-mjml.ts` | Editor blocks → MJML |
| `render.ts` | MJML → HTML (inlined CSS), HTML → text |
| `merge-tags.ts` | From the Blueprint's `backend/modules/campaigns/examples/render-email.ts` |
| `links.ts` | Rewrite links for click tracking (skip unsubscribe, mailto, tel) |

**Tests:** snapshot HTML for each block type; Litmus/Email on Acid screenshots before
releases (optional).
