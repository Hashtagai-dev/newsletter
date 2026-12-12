---
name: add-email-provider
description: Add a new email sending provider to the newsletter platform (e.g. Postmark, Mailgun, Resend, SendGrid, SMTP relay) - the EmailProvider adapter, rate limits, idempotency, webhook event mapping with signature verification, and tests with the provider's sandbox.
---

# Add an email provider

1. **Adapter** implementing `EmailProvider`:
   - `send({ from, to, subject, html, text, headers, idempotencyKey })` → `{ messageId }`;
   - map the errors to `temporary` (retry) vs `permanent` (fail the send) vs `rate_limited`
     (backoff).
2. **Headers:** confirm that the provider passes `List-Unsubscribe` and
   `List-Unsubscribe-Post` unchanged (some need a special field).
3. **Rate limit:** the default per second from the provider's docs; configurable.
4. **Idempotency:** use the provider's idempotency header if offered; otherwise store the
   message id before marking it sent and look it up on a retry.
5. **Webhooks:**
   - an endpoint `/webhooks/<provider>`;
   - **verify the signature**;
   - map the delivered / bounce (hard/soft, code) / complaint / unsubscribe events to
     `DeliveryEvent`.
6. **Domain setup:** the DNS records the provider needs (DKIM CNAMEs, return-path), shown in
   the settings.
7. **Tests:** the provider sandbox or recorded webhooks; a bounce → suppression; a 429 →
   backoff without a duplicate.
