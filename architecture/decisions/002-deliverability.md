# 002: Deliverability

**Status:** accepted

- **DNS on the sending domain:**
  - SPF including the provider;
  - **DKIM** signed by the provider with the domain's key (aligned);
  - **DMARC** `p=none` at first, then `quarantine`;
  - a custom MAIL FROM / return-path subdomain;
  - the settings page checks each record live and explains how to fix it.
- **Headers:** `List-Unsubscribe` + `List-Unsubscribe-Post` (RFC 8058) on every campaign
  (`renderEmail`), `List-Id`, `Feedback-ID` (Gmail).
- **Events** (`examples/bounces.ts`):
  - hard bounces and complaints → suppress immediately;
  - soft bounces → suppress after 3 in a row;
  - provider webhooks → `delivery_events` → `applyEvent`.
- **Campaign guard:** `shouldPause` evaluated every 1,000 sends; pauses with a reason shown to
  the user.
- **List hygiene:**
  - a sunset policy: subscribers with no opens/clicks in 12 months get a re-engagement email,
    then are removed;
  - imports reject role addresses (`abuse@`, `postmaster@`) and obvious typos (`gmial.com`
    suggestions).
- **Warm-up:** new domains/IPs start with small daily volumes to the most engaged
  subscribers.
- **Content:**
  - a text part always;
  - images with alt text;
  - no URL shorteners;
  - the tracking domain on the same organizational domain.
