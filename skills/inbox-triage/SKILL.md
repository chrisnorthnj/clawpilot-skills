# Inbox Triage

**Platform:** Windows (uses Outlook COM)
**Runs as:** Clawpilot scheduled automation (recommended every 1–3 hours during work hours)

Silently tags recent Outlook emails as **ATTENTION** (red) or **Potential Noise** (dark grey) using a user-maintained rules file. No summary email, no Teams ping — the only output is updating an Outlook category and a local log file.

## How to invoke

Paste the contents of [`automation-prompt.md`](automation-prompt.md) into a Clawpilot automation as the step prompt. Replace the path placeholders (`<RULES_PATH>`, `<SCRIPT_PATH>`, `<LOG_PATH>`) with your real paths from `setup.md`.

## How it works

1. **Reads the rules file** (`inbox-triage-rules.md`) to refresh on the user's VIPs and patterns.
2. **Pulls recent emails** via `m365_list_emails` (last N hours).
3. **Decides** ATTENTION / Potential Noise / leave-alone for each email per the rules.
4. **Edits `apply-cats.ps1`** — appends/updates the `$rules` array with new subject substrings.
5. **Runs the script** — applies categories via Outlook COM (preserves any existing categories).
6. **Reads the log** to verify.
7. If a judgment call was ambiguous, appends a note to the rules file's "Open questions" section so the user can tune later.

## Why Outlook COM and not Microsoft Graph?

Setting categories via Graph requires admin consent for `MailboxSettings.ReadWrite` which most Microsoft tenant users can't get. Outlook COM works against the local desktop client without any consent.

## Why "tag silently" instead of a summary email?

The point is to make the inbox itself the dashboard. A red row = read it. A grey row = skip. No second surface to check.
