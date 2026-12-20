# TrouvePro — Québec RBQ Marketplace & Rencontres

> **Back to Library:** [README.md](../README.md) · [PROJECTS.md](../PROJECTS.md) · [GITHUB-RULES.md](../GITHUB-RULES.md)

| Field | Value |
|---|---|
| **Repository** | [`canadaservcorp-tech/trouvepro`](https://github.com/canadaservcorp-tech/trouvepro) |
| **Visibility** | `PRIVATE` |
| **Status** | Live |
| **Live URL / Target** | https://mytrouvepro.net |
| **Hosting / DNS** | Railway + Supabase |
| **Local PC Path** | — |
| **Agent Rules** | PR #108 (`CLAUDE.md` + `AGENTS.md` + `.gitignore`, CI passing) |

## Role
Proximity-search marketplace for Québec RBQ contractors + rencontres waitlist/app.

## Key Files & Folders
`package.json`, `db.js`, `lib/`, `README.md`, `DEPLOY.md`, `Dockerfile`

## Rules & Notes
Do not rename repo (breaks Railway). PayPal only (never Stripe). Keep `UNSUB_SECRET` when rotating `JWT_SECRET`. Contact: `info@mytrouvepro.net` only.
