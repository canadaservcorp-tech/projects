# PROJECTS.md — registre central des projets de Hicham

> **Protocole (Devin + Claude, les deux lisent ce fichier) :**
> 1. **À l'ouverture d'une session ou en reprenant après une pause** : lire ce
>    registre, puis `git status` + `git log --oneline -10` dans chaque projet
>    concerné — c'est comme ça qu'on voit ce que l'autre agent a fait pendant
>    l'absence (limites Devin, etc.).
> 2. **Quand on crée ou modifie un projet** : ajouter/mettre à jour la ligne
>    ci-dessous (chemin, repo, fichier de règles, statut, date). Le commit
>    comme les autres changements.
> 3. **Le transport de synchro = git.** Tout projet actif doit avoir un repo
>    GitHub et des règles (`CLAUDE.md` pour Claude, `AGENTS.md` pour Devin).
>    On push à la fin du travail, on pull/log au début.
> 4. **Jamais de doublon** : si un agent a fait ou commencé la tâche, vérifier
>    son travail (git log/status, `HANDOFF.md`, artefacts) et continuer — pas
>    repartir de zéro. Arrêt en pleine tâche → commit `WIP:` ou `HANDOFF.md`.

| Projet | Chemin local | Repo GitHub | Règles | Rôle | Statut |
|---|---|---|---|---|---|
| career-agent | `C:\Users\hisha\OneDrive\سطح المكتب\hisham\devin\career-agent` | canadaservcorp-tech/career-agent | CLAUDE.md + AGENTS.md | Scan emplois QC, scoring, lettres, site CV + agent chat Railway | Actif — scan 7h05 quotidien |
| outils-ventes | `C:\Users\hisha\outils-ventes` | canadaservcorp-tech/outils-ventes | CLAUDE.md + AGENTS.md | Prospection Entretien Laval / Chiffons ÉCO | Actif |
| hicham-cv (site) | `…\career-agent\site` | canadaservcorp-tech/hicham-cv | dans career-agent | Site CV machine-readable GitHub Pages | Live |
| documents (bibliothèque) | `…\devin\documents` | canadaservcorp-tech/documents (**PRIVÉ**) | — | Fichiers générés : PDF, Excel, Word, études, dossiers | Actif |
| rajahammoud (site client CCL) | `C:\Users\hisha\rajahammoud` | canadaservcorp-tech/rajahammoud | README.md | Nouveau site de Dr Raja Hammoud (209 œuvres, FR/EN). Domaine + courriel artiste@ chez IONOS (garder MX/SPF/DKIM) | Live sur rajahammoud.com (GitHub Pages, DNS IONOS @/www → 185.199.108.153 le 2026-12-10) |
| sadaaalarz (journal arabe) | `…\devin\sadaaalarz` | canadaservcorp-tech/sadaaalarz | CLAUDE.md + AGENTS.md | Journal en ligne arabe RTL non-partisan/laïque — **trilingue** (ar /fr/ /en/, slug partagé). Statique — articles MD dans `articles/`, `python build.py` → `docs/`. Pubs = liste `ADS`. SEO complet (sitemap/hreflang/JSON-LD). Masthead+ethics pour subventions presse. ISSN+BAnQ soumis 2026-12-13 | Live on https://sadaalarz.com（GitHub Pages + HTTPS, DNS IONOS 2026-12-13。 A→185.199.108.153 + www CNAME）。المطرقة par courriel → info@sadaalarz.com, poll 15 min (`sadaaalarz-matraqa-poll`) + instant via matraqa-publish.bat. Édition auto 6 h = robot v2 dans GitHub Actions (2026-12-16 : sources réelles, texte complet, vérification des faits, anti-copie ; tâche Windows reste désactivée) ; scripts PC font `git pull --rebase` avant push |
| formation-ancrage (site formateur) | sources dans `…\devin\documents\apercus\formation-ancrage\source` (build.py) | canadaservcorp-tech/formation-ancrage (ouvert) + canadaservcorp-tech/formation (protégé) | — | Site du dispensateur de formation (Hicham, NEQ 2280629637), FR + EN : 2 formations, qualifications, OTPQ, projets, cas vécus, Pirnar 2021, livre, financement. Deux copies : formation-ancrage = lien envoyé à la RBQ, tout visible, noindex ; formation = public, 9 points + cas vécus chiffrés (mot de passe FORMATION_SITE_PW dans outils-ventes/.env). Modifier fr.src.html/en.src.html puis build.py ; jamais les *.src.html dans un repo public. Diapos formation 2 : apercus/formation-ancrage/formation2-slides | Live (2026-12-17) : https://canadaservcorp-tech.github.io/formation/ et https://canadaservcorp-tech.github.io/formation-ancrage/ |
| projects (ce registre) | `…\devin\projects` | canadaservcorp-tech/projects | — | Registre central lu par tous les agents | Actif |

## Fichiers générés (PDF, Excel, Word, études, dossiers)

- **Convention** : tout agent qui produit un fichier partageable le dépose dans
  `devin\documents\<type>\` (`pdf/`, `excel/`, `word/`, `etudes/`), commit +
  push. Repo **privé** — données de contact, soumissions, études OK.
- **Jamais** de données privées dans les repos publics (career-agent,
  outils-ventes, hicham-cv, projects).
- Fichiers restant locaux : `outils-ventes\carrosseries\*.xlsx`,
  `career-agent\output\applications\` (brouillons lettres), scans `output/`.
- Chaque ajout important → noter ici ou commit message suffit (git log = historique).

## Données collectées — où lire chaque dataset

| Données | Local (agents sur la machine) | Cloud (via GitHub) |
|---|---|---|
| Emplois scannés (345+) | `career-agent\data\jobs.db` — `python -c "import sqlite3; ..."` ou sqlite3 CLI | `canadaservcorp-tech/career-agent` → `export/jobs.json` |
| Santé des sources / derniers scans | `career-agent\output\scan-*.md`, `data/jobs.db` table `runs` | `…/career-agent` → `export/runs.json`, `export/latest-scan.md` |
| Profil de Hicham (règles, arguments) | `career-agent\profile\profile.yaml` | `…/career-agent` → `profile/profile.yaml` |
| Listes prospection + logs envois | `outils-ventes\listes\`, `sent*.log` | `canadaservcorp-tech/outils-ventes` |
| Secrets (jamais en git) | `outils-ventes\.env`, `career-agent\chatbot\.env` | — local seulement |

L'export `export/` est régénéré et poussé chaque matin par `run-scan.bat`
(7h05) — les agents cloud lisent toujours la version de la veille au plus tard.

## Chaîne de commande

**Devin = orchestrateur + données centrales · Claude = exécuteur.** Voir les
CLAUDE.md/AGENTS.md des projets. Hicham approuve tout envoi/changement de règle.
