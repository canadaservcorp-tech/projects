# GITHUB-RULES.md — Mandatory GitHub & Agent Organization Rules (`canadaservcorp-tech`)

Every **Claude Code** agent and **Devin** session working on any `canadaservcorp-tech/*` repository MUST follow these rules.

## 1. Chain of Command
- **Devin** = orchestrator, architecture, central data, scoring/business rules, secrets, Railway/Netlify/DNS deployments, and PR merges.
- **Claude Code** = local executor (scripts, routine code/content edits, local scans, drafts). Propose — do not unilaterally apply — changes to `profile.yaml`, `scoring.py`, DNS, or deployment configs.
- **No other bots**: no GitHub Copilot, GitLab Duo, or third-party auto-commit agents on these repos.

## 2. Session Start & End Protocol
- **Start**: `git pull --ff-only`, read `PROJECTS.md` (in `canadaservcorp-tech/projects`) and the repo's `CLAUDE.md` / `AGENTS.md`, then check `git status` and `git log --oneline -10` + `HANDOFF.md` (if present). Never duplicate work another agent already started or finished.
- **End**: commit clean, focused changes, push your branch, and update `PROJECTS.md`, `README.md`, and `library/<repo>.md` in `canadaservcorp-tech/projects` whenever a repo is created, archived, moved, or changes hosting/status. If stopping mid-task, leave a short `HANDOFF.md` or `WIP:` commit.

## 3. Repository Structure & Hygiene
Every active repository MUST have:
1. `CLAUDE.md` (with the standard header below referencing `projects/GITHUB-RULES.md` and `projects/PROJECTS.md`).
2. `AGENTS.md` (or pointer to `CLAUDE.md`).
3. `.gitignore` blocking secrets, runtime data, and build noise (`.env*`, `data/`, `output/`, `*.db`, `*.log`, `node_modules/`, `__pycache__/`, `*.xlsx` exports).
4. A clear one-line GitHub repository description (purpose + live URL if applicable).

## 4. Branch & PR Discipline
- Default branch is `main`.
- **Devin** opens branches named `devin/<unix-ts>-<short-slug>` and works via PRs.
- **Claude Code** on local repos uses short-lived branches (`claude/<short-slug>`) or clean linear commits when explicitly working on `main` for daily automated exports.
- Delete merged branches immediately. Only long-lived branches allowed are `main`, `cloud-state` (automated runtime state), and `gh-pages` (where used).
- **Never** rename or delete a repository without Hicham's explicit approval (renaming breaks Netlify and Railway auto-deploys). Mark obsolete repos as **Archived** instead.

## 5. Secrets & Privacy (Zero Tolerance)
- **Never commit** `.env`, API keys, tokens, passwords, private keys, or personal spreadsheets/PDFs into any code repository.
- **Private vs Public**:
  - Shareable generated files (PDFs, Word, Excel, studies, client decks) go ONLY in `canadaservcorp-tech/documents` (**PRIVATE**), organized under `pdf/`, `excel/`, `word/`, `etudes/`, `apercus/`.
  - Never put private data (client lists, personal phone/email, accounting, internal drafts, CVs with private notes) in any **PUBLIC** repo.
- **GitHub Actions secrets**: store only the minimum scoped secrets needed for that workflow (e.g. `STATS_TOKEN` + `OUTREACH_TOKEN` instead of a full workspace `RAILWAY_API_TOKEN`).

## 6. Standing User Rules (Apply Everywhere)
- **Name spelling**: always **Hicham Zein Eddine** — never "Hisham" in any document, site, email, or signature (mailbox addresses like `hisham@` stay as-is).
- **No unauthorized emails or submissions**: never send/reply to an email or submit an application without Hicham's explicit approval (exception: explicitly enabled automated pipelines like `career-agent` auto-apply).
- **Public website contact policy**: show `info@<domain>` only — no personal phone, WhatsApp, `hisham@`, or personal name (except explicit per-site exceptions documented in that repo's `CLAUDE.md`).

## 7. Standard `CLAUDE.md` Header (Copy to Every Active Repo)
```markdown
> **GitHub & Agent Rules:** Follow `canadaservcorp-tech/projects` (`PROJECTS.md` + `GITHUB-RULES.md`).
> Start every session with `git pull --ff-only` and `git log --oneline -10`. Never commit `.env`, secrets, `data/`, or `output/`. Never send emails or rename/delete repos without Hicham's explicit OK.
```
