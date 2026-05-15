# Automation Prompt

Paste this into a Clawpilot automation as the step prompt. **Before saving, replace the three placeholders:**

- `<RULES_PATH>` — full path to your `inbox-triage-rules.md`
- `<SCRIPT_PATH>` — full path to your `apply-cats.ps1`
- `<LOG_PATH>` — full path to `apply-cats.log` (same folder as the script)

---

```
Triage my inbox using the Outlook category system.

STEP 1 — Read the tuning rules (always do this first):
Read <RULES_PATH> to refresh on my preferences, VIP list, and any tuning notes I have added since last run.

STEP 2 — Pull recent emails:
Use m365_list_emails for the inbox covering the last 3 hours (startDate = now minus 3h). Include id, subject, from, toRecipients, ccRecipients, categories, importance, bodyPreview, isRead.

STEP 3 — For each email NOT already categorized as ATTENTION or Potential Noise, decide:
- ATTENTION (red) if: from a VIP, direct ask to me, deadline today/tomorrow, time-sensitive, or matches an "Always ATTENTION" pattern in the rules file.
- Potential Noise (dark grey) if: matches an "Always Potential Noise" pattern.
- Leave uncategorized if: substantive customer/partner threads, real meeting invites, anything ambiguous. WHEN UNSURE, LEAVE UNCATEGORIZED.

Preserve any existing categories already set by Outlook rules — don't strip them, just add or skip ATTENTION/Potential Noise.

STEP 4 — Apply categories via Outlook COM:
Edit <SCRIPT_PATH> — update the $rules array with the substring matches and categories you decided in step 3 (use simple ASCII subject substrings, case-insensitive matching is built in). Then run:
  powershell.exe -ExecutionPolicy Bypass -NoProfile -File "<SCRIPT_PATH>"
Then read <LOG_PATH> to verify.

STEP 5 — DO NOT send a notification, summary email, or Teams message. The whole point is no extra dashboard. Just tag silently and exit. The only acceptable user-visible output is updating the apply-cats.log file.

STEP 6 — If you encountered any judgment calls you weren't sure about, append a brief note to the "Open questions / things to ask <user>" section of the rules file so I can review and tune later.

Run this step now. Output ONLY the result — no preamble, thought process, or narration.
```
