# Stack: what can be used, and when

## Default: Angular + NestJS + PostgreSQL + SES

| Part | Choice | Notes |
|---|---|---|
| Web | **Angular 20+**: standalone, zoneless, signals | Public pages server-rendered or static (fast, no JS needed) |
| Email rendering | **MJML** (blocks → MJML → responsive HTML) + a plain-text version | `packages/email-render` |
| API + worker | **NestJS** + **pg-boss** | |
| DB | **PostgreSQL 16** | Send rows claimed with `SKIP LOCKED` |
| Provider | **Amazon SES** (SNS webhooks for events), or Postmark/Resend/SendGrid/Mailgun via one `EmailProvider` interface | Rate limits per provider |
| Tracking | Own redirect + pixel endpoints on a tracking subdomain | |

## Track B: Next.js

Next.js 15+ (Plunk's stack) with the same dispatch rules.

## Other languages

| Language | Notes |
|---|---|
| Go | listmonk: a single binary with goroutine workers and per-message rate limiting |
| Elixir | Keila: Oban for jobs |
| PHP | Mautic, Sendy |

## Not recommended

| Option | Why |
|---|---|
| Sending through a personal Gmail/Workspace SMTP | Daily limits, blocked as spam |
| Looping over subscribers in one request handler | Timeouts, duplicates after retries |
| Building HTML emails without a framework | Breaks in Outlook and dark mode |
| Buying lists | Illegal under GDPR and kills deliverability |
