# Launch checklist

- [ ] Sending a campaign to 100,000 test subscribers twice (simulated crash mid-way) delivers exactly 100,000 emails (provider sandbox counts).
- [ ] SPF, DKIM (aligned) and DMARC pass on the sending domain (mail-tester ≥ 9/10).
- [ ] One-click unsubscribe works from Gmail's button; the address is suppressed within seconds.
- [ ] Hard bounce and complaint webhooks suppress the address (tested with the provider simulator).
- [ ] Unconfirmed subscribers never receive campaigns (tested).
- [ ] Data export and erasure for a subscriber work; consent records kept.
- [ ] Every screen has loading, empty, error and content states. Keyboard and contrast are
      checked.
- [ ] Backups with a tested restore. Error tracking, uptime checks and alerts on failed jobs.
- [ ] `guides/security.md` release checklist is done.
