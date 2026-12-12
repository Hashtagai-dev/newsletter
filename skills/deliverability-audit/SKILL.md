---
name: deliverability-audit
description: Audit a newsletter platform's deliverability - DNS (SPF, DKIM alignment, DMARC), headers (RFC 8058 unsubscribe, List-Id), content (text part, size, links), list hygiene (bounces, complaints, inactive subscribers) - with a report and fixes.
---

# Deliverability audit

1. **DNS:** `dig` the SPF (≤ 10 lookups), the DKIM selector, DMARC (policy, `rua` reports) for
   the from domain; check the DKIM `d=` aligns with the From domain in a real message's
   headers.
2. **A real send** to mail-tester.com and to Gmail/Outlook/Yahoo seed accounts: the inbox vs
   spam placement, the "Authentication-Results" headers, the unsubscribe button present.
3. **Headers:** `List-Unsubscribe` (https + mailto), `List-Unsubscribe-Post`, `List-Id`,
   `Feedback-ID`; the POST one-click actually unsubscribes.
4. **Content:**
   - the text part present;
   - HTML < 100 KB;
   - no shorteners;
   - the tracking domain aligned;
   - the image/text balance;
   - alt texts.
5. **Lists:**
   - the bounce and complaint rates for the last 5 campaigns;
   - suppressions growing as expected;
   - the share of subscribers inactive for 12 months → propose the sunset campaign.
6. **Report:** the findings with severity and the exact fix (DNS record values, settings).
