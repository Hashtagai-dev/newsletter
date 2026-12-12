# Questionnaire: ask before building

**How to use it:**
- Ask in **one message**, in the person's language. The questions are written for people who
  have never programmed.
- Skip what the request already answers.
- ★ marks the default.
- Record the answers in `specs/000-foundation/spec.md`.

---

**1. Who sends the emails?**
- a) ★ Only us (our own newsletter)
- b) Many customers, each with their own audience (a product we sell)

→ b: workspaces, a sending domain per customer, abuse controls, plans by subscribers/emails.

**2. How many subscribers, roughly, and how often do you send?** (for example 20,000, weekly)

→ The provider and the sending speed.

**3. Which email provider?**
- a) ★ Amazon SES (cheapest at volume)
- b) Postmark / Resend / SendGrid / Mailgun
- c) Our own SMTP server
- d) Don't know → SES

**4. What do people subscribe to?**
- a) ★ One newsletter
- b) Several topics they can choose (lists / preferences)

**5. Will you send automatic emails** (a welcome series, a sequence after signup)?
- a) Yes
- b) ★ Not at first

**6. How should emails be written?**
- a) ★ A visual editor with blocks (images, buttons, columns)
- b) Markdown / plain text style
- c) Raw HTML from a designer

**7. Should past issues be readable on a public web page?**
- a) Yes (archive)
- b) ★ No
