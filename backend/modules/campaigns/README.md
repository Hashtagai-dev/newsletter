# campaigns module

**Owns:** `campaigns`, templates usage, preflight.

**Preflight** (before scheduling/sending):
- `unknownTags` (`examples/render-email.ts`);
- the template has `{{ content }}` and an unsubscribe link;
- a text part;
- the from domain verified;
- the audience count > 0;
- images have alt;
- the size < 100 KB (Gmail clips at 102 KB).

**Render once per campaign** (blocks → HTML with the template), then `fillTags` per subscriber in the dispatch. Link rewriting for the click tracking is done at the campaign render (the `campaign_links` ids), with `{sendId}` filled per send.
