# modules/

`subscribers`, `lists`, `segments`, `imports`, `templates`, `campaigns`, `dispatch`,
`deliverability`, `tracking`, `automations`, `public` (+ `auth`, `api-keys`). Each one with
hard parts is described in the Blueprint's `backend/modules/<name>/README.md`.

**Rule:** only `dispatch` calls the provider for campaigns; transactional sends use the same
adapter with their own queue.
