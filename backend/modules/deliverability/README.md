# deliverability module

**Owns:** `delivery_events`, `suppressions`, the domain checks.

- **Webhook:**
  1. Verify the signature.
  2. Store the raw event.
  3. Map to a `DeliveryEvent`.
  4. `applyEvent` (`examples/bounces.ts`) on the address health.
  5. Insert the suppression if needed; for unsubscribes from the provider, also mark the subscriptions.
- **Domain checks:** resolve the SPF, DKIM selectors and DMARC; show the pass/fail with the expected records.
