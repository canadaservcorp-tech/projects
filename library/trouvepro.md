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

## Recent changes
- 2026-12-24: PR #110 (27 Rencontres pages, `utm_source=rencontres-<slug>` on signup buttons, Google terms fix) and PR #111 (no paid-chat wording during the offer) are live. Rencontres is free until 2027-06-30 (`DATING_FREE_UNTIL` on Railway): Hicham wants to keep it free until then. Next: early January, see which pages bring signups before adding more towns; town pages are about 98% identical, add real local content first.
