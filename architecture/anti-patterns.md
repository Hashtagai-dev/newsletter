# Anti-patterns

| Don't | Why it breaks | Do instead |
|---|---|---|
| Sending then recording | A crash after sending → resend to everyone | Insert the send row first (unique), send, then mark sent |
| `OFFSET` pagination over subscribers for sending | Skips/duplicates when the list changes mid-send | Materialize sends at start; claim with `SKIP LOCKED` |
| Ignoring provider rate limits | Throttled, then errors, then retries → duplicates | A token bucket per provider; backoff on 429 |
| Treating opens as exact | Apple Mail Privacy Protection preloads pixels | Label opens "approximate"; rely on clicks for engagement |
| Unsubscribe that requires login or several steps | Spam complaints instead; illegal in many places | One click, no login; preferences optional |
| Removing bounced addresses from the list only | Another list/campaign emails them again | Global suppression table checked at send time |
| Escaping nothing in merge tags | Broken layouts, injection | `fillTags` with HTML escaping; subjects without newlines |
| Tracking links that rewrite every URL including unsubscribe | Breaks unsubscribe or mailto | Skip `mailto:`, unsubscribe and `{{ }}` links |
| One giant `CampaignEditorPage` | Unreadable | `CampaignEditorPage` composes `CampaignHeaderFields`, `AudiencePicker`, `EmailEditor` (blocks), `PreviewPane`, `TestSendDialog`, `ScheduleDialog`, `PreflightChecklist` |
| A spinner while stats load | Slow-feeling | `StatTile` skeletons + chart skeletons |
