# Inbox Triage — Setup

One-time setup, ~10 minutes.

## Prerequisites

- Windows with desktop Outlook (classic or new — COM works for both)
- Clawpilot installed and signed into M365
- Two Outlook categories created in your mailbox:
  - **ATTENTION** (red)
  - **Potential Noise** (dark grey)

To create the categories: in Outlook → **Categorize → All Categories → New** → name them exactly as above and pick the colors. (Optional but recommended: add an Outlook conditional formatting rule that fills the entire row with the category color so you can scan visually.)

## 1. Copy the script

Pick a stable location (your Documents folder is fine). Copy `apply-cats.ps1` there. Example:

```
C:\Users\<you>\Documents\Clawpilot\inbox-triage\apply-cats.ps1
```

The script will create `apply-cats.log` next to itself when it runs.

## 2. Create your rules file

Copy `inbox-triage-rules.template.md` into your Clawpilot session-state folder and rename to `inbox-triage-rules.md`:

```
C:\Users\<you>\.copilot\session-state\<some-session-id>\files\inbox-triage-rules.md
```

(Any persistent path works — the rules file just needs a stable location the automation can read each run. Session-state `files/` is a good choice because Clawpilot won't garbage-collect it.)

Open the file and fill in your VIPs and patterns. The template has placeholders.

## 3. Create the Clawpilot automation

In Clawpilot, ask: *"Create an automation called 'Inbox Triage' that runs every hour during work hours with this prompt:"* — then paste the contents of `automation-prompt.md` from this skill folder, **replacing the three path placeholders**:

- `<RULES_PATH>` → the path from step 2
- `<SCRIPT_PATH>` → the path from step 1
- `<LOG_PATH>` → same folder as the script, filename `apply-cats.log`

## 4. First run

Trigger the automation manually once (`m_run_automation_now`) and check:

- The log file shows `DONE Tagged:N Skipped:N Failed:0`
- A few recent emails in your inbox now have the ATTENTION or Potential Noise category

## 5. Tune over time

When the automation makes a bad call (tags something Noise that you wanted to see, or vice versa), open the rules file and add a pattern. The automation re-reads it on every run — no code changes needed.

## Troubleshooting

- **`Permission denied` running the .ps1** — Clawpilot will prompt the first time; approve. If the prompt doesn't appear, run the script manually once from PowerShell to confirm Outlook COM works.
- **`got 0 items`** — the script restricts by `[ReceivedTime]` over the last 30 hours. If your inbox uses a different default folder, edit the `GetDefaultFolder(6)` line.
- **Categories aren't sticking** — confirm both categories exist in your master category list (`Categorize → All Categories`).
