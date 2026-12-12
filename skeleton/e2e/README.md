# e2e/

Playwright against a seeded stack.

**Journeys:**
- visitor subscribes on the form → gets the confirmation email → confirms → appears as confirmed;
- write a campaign with {{ subscriber.first_name | "there" }} → send a test → schedule for tomorrow 9:00 → it sends;
- subscriber clicks unsubscribe in Gmail → suppressed → the next campaign skips them;
- campaign report: delivered, opens, clicks per link, unsubscribes, bounces;
- import a CSV of 5,000 with a consent source → duplicates merged, suppressed ones skipped.
