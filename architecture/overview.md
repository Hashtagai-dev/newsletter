# Overview

```
 forms / API / import ──► subscribers (+ consent) ──► double opt-in ──► confirmed in lists
 campaign (template + content + audience) ──► schedule ──► dispatch:
     1. materialize: INSERT campaign_sends for every eligible subscriber (once, unique)
     2. N workers: claim_send_batch(200) ──► render (merge tags) ──► provider (rate-limited) ──► mark sent
 provider webhooks ──► delivered / bounce / complaint ──► suppression + stats
 tracking: /o/:id (open pixel) · /c/:id/:link (click redirect) · /u/:token (unsubscribe)
```

## Concepts

| Concept | Meaning |
|---|---|
| **Subscriber** | Email + attributes (JSON) + status (`active`, `blocklisted`) + consent records |
| **List** | A topic people subscribe to; `single` or `double` opt-in; public lists appear on the preferences page |
| **Subscription** | Subscriber × list: `unconfirmed`, `confirmed`, `unsubscribed` |
| **Segment** | Saved rules on attributes and behaviour, evaluated at send time |
| **Template** | The layout (header, footer, styles) with a `{{ content }}` slot |
| **Campaign** | Subject, preheader, from, content, template, audience (lists + segment), schedule, status |
| **Send** | One row per campaign × subscriber: `queued → sending → sent \| failed \| skipped` |
| **Suppression** | An address that must never be emailed (bounce, complaint, unsubscribe-all, manual) |

## Campaign states

`draft → scheduled → sending → sent` (+ `paused`, `cancelled`). Pausing stops claiming new
batches; resuming continues with the remaining queued sends.
