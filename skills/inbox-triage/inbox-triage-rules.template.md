# Inbox Triage — Tuning Notes

This file tells the **Inbox Triage** automation how to categorize your email.
Edit it freely — the automation re-reads it on every run.

## Buckets

- **🔴 ATTENTION** — needs your eyes/action: direct asks, deadlines, VIP senders, time-sensitive (today/tomorrow), things only you can do.
- **⚫ Potential Noise** — newsletters, automated nags, marketing, "+1 / me too" pile-ons, DL chatter where you aren't directly named, recruiting system blasts.
- **⚪ Leave uncategorized** — substantive customer/partner threads, real meeting invites, and anything ambiguous. Always default here when unsure.

## VIPs (anything from these people = ATTENTION, regardless of content)

<!-- Add one per line. Email is the matcher; name is for your reference. -->

- Your Manager (manager@example.com)
- Skip-level (skip@example.com)
- Key peer (peer@example.com)

## Always ATTENTION (patterns)

<!-- Subject substrings or descriptions. The AI matches case-insensitively. -->

- Direct asks where you are the only To: recipient and the body asks a question
- Anything mentioning <important project codename or person>
- SECURITY ADVISORY for the **current day** at your office location
- Required learning **first nag** ("You still have time to complete...") — but subsequent nags become Noise

## Always Potential Noise (patterns)

- "Compete Win" pile-on threads (any region) — original post AND every "+1 / nice job" reply
- Any thread where peers are replying "mine looks good" to a manager's group ask
- mylearn / learning@microsoft.com registration confirmations
- MSGSOC retroactive advisories (yesterday's date, NOT today's) and general "best practices" PDFs
- Recruiting system: "Please provide Feedback for [Name]"
- Viva Engage announcements ("New issue of What's Next…")
- MFM Idol Hour, Spotlight, certification leaderboard fluff
- External marketing: Stripe, Tom Bihn, SalesLoft, InstallerSHOW, etc.
- Service Awards milestone reminders (already tagged once = leave further reminders alone)

## Substantive threads — leave uncategorized (don't tag at all)

<!-- Active customer/partner engagements where you want to scan the full thread without color noise. -->

- <Customer name> <project name>
- <Partner name> <topic>

## Open questions / things to ask <user>

(none yet — populate as the automation encounters judgment calls)

## Change log

- YYYY-MM-DD: Initial rules.
