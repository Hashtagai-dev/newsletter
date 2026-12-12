# tracking module

**Owns:** the public tracking endpoints.

- **Open:** insert an event (dedupe per send per hour); always return the pixel quickly.
- **Click:**
  1. Look up the link (campaign-scoped).
  2. Insert the event.
  3. 302.
  An unknown link → the archive page, never an open redirect.
- **Unsubscribe:**
  - token → subscriber + campaign → mark the subscriptions of the campaign's lists `unsubscribed`;
  - a consent record;
  - the "all" option → suppression.
  The POST one-click must work without cookies or JavaScript.
