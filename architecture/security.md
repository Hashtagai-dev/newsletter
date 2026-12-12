# Security, consent and privacy

The baseline is in `guides/security.md`.

## Consent (GDPR, ePrivacy, CAN-SPAM, CASL)

- **Record for every subscription:**
  - the source (form id, import file, API key);
  - the time;
  - the IP country;
  - the consent text version;
  - the confirmation time (double opt-in).
- **Double opt-in by default.** The confirmation link token expires in 7 days; the unconfirmed
  rows are deleted after 30.
- **Imports require a consent source** and a checkbox "these people agreed to receive email
  from us".
- **Every bulk email contains:**
  - the sender's identity and postal address (CAN-SPAM);
  - an unsubscribe link;
  - why they get it ("You subscribed to X").
- **Erasure:** delete the subscriber's data and keep only a hashed email in suppression (so
  they are never re-imported and emailed).

## Abuse (when customers send — Q1 = b)

- Verify the sending domains (DKIM records) before sending.
- New accounts get a low daily limit, raised with a good history.
- Automatic pause on high bounce/complaint rates (`shouldPause`); reviewed by the staff.
- Content scanning for phishing keywords/links (Google Safe Browsing API).

## Access

| Capability | Owner | Admin | Editor | Viewer |
|---|---|---|---|---|
| Sending domains, provider keys, billing | ✓ | — | — | — |
| Send / schedule campaigns | ✓ | ✓ | — | — |
| Write campaigns, templates | ✓ | ✓ | ✓ | — |
| Export subscribers | ✓ | ✓ | — | — |
| See stats | ✓ | ✓ | ✓ | ✓ |

- **Tokens** in links (confirm, unsubscribe, preferences): HMAC-signed `subscriberId + purpose`,
  never the raw email.
- **Provider webhooks:** verify the signatures (SNS signature, the Postmark basic auth / IPs).
