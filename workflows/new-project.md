# Workflow: new project from this Blueprint

1. **Questionnaire** (`start/questionnaire.md`). Record the answers in
   `specs/000-foundation/spec.md`.
2. **Foundation:**
   - Pick the stack (`start/stack.md`).
   - Scaffold with the official generators.
   - Copy the skeleton READMEs (skill `folder-readmes`).
   - Set up lint, format, tests, CI and docker compose.
3. **Data:** migrations from `data/schema.sql`, plus a seed with realistic sample data.
4. **Slices, in order.** Each one is a spec, then tasks, then verification (`start/spec-driven.md`):
   1. Subscribers + lists + double opt-in + signup form.
   2. Campaign editor (Markdown/HTML) + test send + send to a list (dispatch, rate limit, once).
   3. Unsubscribe (one-click + preferences) + provider webhooks + suppression.
   4. Block editor + templates + merge tags.
   5. Stats: opens, clicks, per-link; campaign report.
   6. Segments.
   7. CSV import with consent; API keys.
   8. Automations, archive, multiple sending domains.
5. **Verify each slice:**
   - lint, test, build;
   - open every screen in its four states;
   - test permissions with a second user.
6. Then `launch-checklist.md`.
