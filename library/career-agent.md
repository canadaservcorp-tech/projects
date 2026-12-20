# Career Agent — Québec Job-Search Pipeline

> **Back to Library:** [README.md](../README.md) · [PROJECTS.md](../PROJECTS.md) · [GITHUB-RULES.md](../GITHUB-RULES.md)

| Field | Value |
|---|---|
| **Repository** | [`canadaservcorp-tech/career-agent`](https://github.com/canadaservcorp-tech/career-agent) |
| **Visibility** | `PRIVATE` |
| **Status** | Actif |
| **Live URL / Target** | Railway (`candidate-agent`) + GitHub Actions |
| **Hosting / DNS** | GitHub Actions (7h05 daily) + PC backup (9h05) + Railway |
| **Local PC Path** | `…\devin\career-agent` |
| **Agent Rules** | PR #6 (`CLAUDE.md` header + `.gitignore`) |

## Role
Automated Québec job scanning, scoring, CV/letter tailoring, auto-apply, and candidate chat agent.

## Key Files & Folders
`scan.py`, `profile/`, `export/`, `chatbot/`, `CLAUDE.md`, `AGENTS.md`, `HANDOFF.md`

## Rules & Notes
Devin owns `profile.yaml`, `scoring.py`, and deployments; Claude Code runs local scans/drafts. Never commit `.env` or `data/jobs.db`.
