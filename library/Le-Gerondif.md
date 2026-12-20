# Le Gérondif — Construction, RBQ & T.P. Inspection

> **Back to Library:** [README.md](../README.md) · [PROJECTS.md](../PROJECTS.md) · [GITHUB-RULES.md](../GITHUB-RULES.md)

| Field | Value |
|---|---|
| **Repository** | [`canadaservcorp-tech/Le-Gerondif`](https://github.com/canadaservcorp-tech/Le-Gerondif) |
| **Visibility** | `PRIVATE` |
| **Status** | Live / Actif |
| **Live URL / Target** | Netlify (`legerondif`) |
| **Hosting / DNS** | Netlify (`site/`) |
| **Local PC Path** | — |
| **Agent Rules** | PR #20 (`CLAUDE.md` + `AGENTS.md` + `.gitignore`) |

## Role
Construction company website, RBQ/APCHQ licence filings, SEAO plans, and prospect lists (Entretien Laval, NEQ 2280629637).

## Key Files & Folders
`site/`, `documents/rbq-apchq/`, `documents/plans/`, `documents/listes/`, `scripts/`

## Rules & Notes
Build site with `DEMO=1 python3 tools/build.py` (demo/noindex) or `RBQ=<num> python3 tools/build.py` (live). Never submit forms/emails without Hicham's OK.
