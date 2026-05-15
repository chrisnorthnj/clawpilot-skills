# Clawpilot Skills

A community collection of shareable skills and automations for [Clawpilot](https://aka.ms/clawpilot) — Microsoft's AI desktop assistant.

Each skill is a self-contained recipe that another Clawpilot user can drop into their setup with minimal fuss. Skills here lean on the tools every Clawpilot install already has: M365 (`m365_*`), file system, shell, and the automations system.

## What's in here

| Skill | What it does |
|---|---|
| [`inbox-triage`](skills/inbox-triage/) | Tags Outlook emails as **ATTENTION** or **Potential Noise** on a recurring schedule using a tunable rules file. Runs silently — no dashboards, no daily summary email. |

## Installing a skill

Each skill folder has its own `setup.md` with the exact steps. The general pattern is:

1. Copy the skill folder somewhere on your machine (or clone this repo).
2. Copy the `*.template.md` file into your Clawpilot session-state and customize it (VIPs, patterns, etc.).
3. Copy any helper scripts (e.g. `*.ps1`) into a stable location.
4. Create a Clawpilot automation pointing at the skill's prompt.

## Contributing

PRs welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for the skill folder layout and conventions.

## License

[MIT](LICENSE) — use, fork, modify freely.
