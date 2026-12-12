# Screens

Every screen lists its components (`guides/components.md`) and its states.

| Route | Components | Loading | Empty | Error |
|---|---|---|---|---|
| `/` | `StatTile` (subscribers, growth 30d, last campaign open/click rate), `GrowthChart`, `RecentCampaigns`, `HealthCard` (domain status, bounce/complaint rates) | Skeleton tiles/chart | Onboarding checklist: verify domain → create list → add form → first campaign | Per-card |
| `/subscribers` | `SubscriberFilters` (search, list, status, segment), `SubscriberTable` → `SubscriberRow` (email, name, lists as chips with status, created), `BulkActions`, `ImportButton`, `AddSubscriberDialog` (with consent fields) | Skeleton rows | "No subscribers yet. Add a signup form or import" | Region error |
| `/subscribers/:id` | `SubscriberHeader`, `AttributesEditor` (JSON key/values), `SubscriptionList`, `ConsentTimeline`, `ActivityList` (sent, opened, clicked), `EraseButton` | Skeleton | — | — |
| `/lists` | `ListTable` (name, opt-in, counts confirmed/unconfirmed/unsubscribed), `FormBuilder` (embed code, hosted form link) | Skeleton | "Create your first list" | — |
| `/segments/:id` | `RuleBuilder` → `RuleRow` (attribute/behaviour, operator, value), `SegmentPreview` (count + sample) | Count skeleton | — | Invalid rule inline |
| `/campaigns` | `CampaignTabs` (drafts, scheduled, sent), `CampaignTable` → `CampaignRow` (name, status badge, audience size, sent date, open/click rate) | Skeleton | "Write your first campaign" | — |
| `/campaigns/:id/edit` | `CampaignHeaderFields` (subject with `TagPicker`, preheader, from), `AudiencePicker` (lists + segment + estimated count), `EmailEditor` (`email-editor.md`), `PreviewPane` (desktop/mobile, dark mode, as subscriber X), `PreflightChecklist`, `TestSendDialog`, `ScheduleDialog` | Editor skeleton | — | Preflight problems listed with links to fix |
| `/campaigns/:id` (sending/sent) | `SendProgress` (sent/total, rate, ETA, pause/resume/cancel, pause reason), `StatsTiles` (delivered, opens ≈, clicks, unsubscribes, bounces, complaints), `LinkTable`, `TimelineChart` | Skeleton | — | — |
| Public pages | `SubscribeForm`, `ConfirmResult`, `UnsubscribeConfirm` ("You've been unsubscribed from X" + undo + preferences), `PreferencesForm`, `ArchiveList` | Server-rendered | — | Friendly invalid/expired link pages |
