# Contributing a skill

Thanks for sharing! Each skill lives in its own folder under `skills/`.

## Folder layout

```
skills/<skill-name>/
  SKILL.md                       # The prompt/instructions Clawpilot follows
  setup.md                       # Human install steps (one page, copy-pasteable)
  *.template.md                  # User-customizable rules/config file (template)
  *.ps1 / *.py / *.sh            # Helper scripts the skill calls
  README.md                      # Optional: longer explainer
```

## Conventions

- **Per-user state stays out of the repo.** Templates only. The user copies them into their own session-state or workspace.
- **Paths in `SKILL.md`** should use `<USER>` or `<SESSION>` placeholders the user will replace during setup, OR be passed in via the automation prompt.
- **No secrets.** Don't commit API keys, account names, real email addresses, internal codenames.
- **Cross-platform when easy.** PowerShell-only is fine if the skill genuinely needs Windows COM (e.g. Outlook). Note the platform in `setup.md`.
- **Idempotent.** Skills should be safe to run repeatedly. If yours mutates state, log what it did.
- **Silent by default.** If your skill is meant to run on a schedule, don't have it spam Teams/email unless that's the point.

## PR checklist

- [ ] New folder under `skills/<skill-name>/`
- [ ] `SKILL.md` and `setup.md` present
- [ ] No secrets, real PII, or org-internal codenames in committed files
- [ ] Added a row to the table in the root `README.md`
- [ ] Tested end-to-end on at least one machine
