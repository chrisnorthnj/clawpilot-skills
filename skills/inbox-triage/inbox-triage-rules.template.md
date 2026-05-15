# Inbox Triage — Tuning Notes

This file tells the **Inbox Triage** automation how to categorize your email.
Edit it freely — the automation re-reads it on every run.

## Buckets

- **🔴 ATTENTION** — needs your eyes/action: direct asks, deadlines, VIP senders, time-sensitive (today/tomorrow), things only you can do.
- **⚫ Potential Noise** — newsletters, automated nags, marketing, "+1 / me too" pile-ons, DL chatter where you aren't directly named, recruiting system blasts.
- **⚪ Leave uncategorized** — substantive customer/partner threads, real meeting invites, and anything ambiguous. Always default here when unsure.

## VIPs (anything from these people = ATTENTION, regardless of content)

<!-- Add one per line. Email is the matcher; name is for your reference. -->

- <Your Manager> (manager@example.com)
- <Skip-level> (skip@example.com)
- <Key peer 1> (peer1@example.com)
- <Key peer 2> (peer2@example.com)

## Always ATTENTION (patterns)

<!-- Subject substrings or descriptions. The AI matches case-insensitively. -->

- Direct asks where you are the only To: recipient and the body asks a question
- Anything mentioning <important project name or person you're tracking>
- Building/site security advisories for the **current day** at your office location
- Required learning **first nag** (e.g. "You still have time to complete...") — but subsequent nags become Noise

## Always Potential Noise (patterns)

<!-- Replace these with the recurring noise patterns YOU see. -->

- Internal "win celebration" pile-on threads — original post AND every "+1 / nice job" reply
- Group-ask threads where peers are replying "mine looks good" to confirm a routine action
- Training system registration confirmations and "you registered for X" emails
- Retroactive security advisories (yesterday's date, not today's) and general "best practices" PDFs
- Recruiting system "Please provide feedback for [Name]" nags
- Internal newsletter / community announcements you've stopped reading
- Internal contests, leaderboards, recognition fluff
- External marketing emails (vendor newsletters, conference promos, webinar invites)
- Anniversary / milestone reminders after the first one

## Substantive threads — leave uncategorized (don't tag at all)

<!-- Active customer/partner engagements where you want to scan the full thread without color noise. -->

- <Customer name> <project name>
- <Partner name> <topic>

## Open questions / things to ask <user>

(none yet — populate as the automation encounters judgment calls)

## Change log

- YYYY-MM-DD: Initial rules.
