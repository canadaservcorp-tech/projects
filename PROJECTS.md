# PROJECTS.md — registre central des projets de Hicham (`canadaservcorp-tech`)

> **Protocole (Devin + Claude, les deux lisent ce fichier + `GITHUB-RULES.md`) :**
> 1. **À l'ouverture d'une session** : lire `PROJECTS.md` et `GITHUB-RULES.md`, puis `git pull --ff-only`, `git status` et `git log --oneline -10` dans chaque projet concerné.
> 2. **À chaque création ou changement de projet** : mettre à jour la ligne correspondante ci-dessous et pousser.
> 3. **Synchro = git.** Tout projet actif doit avoir `CLAUDE.md`, `AGENTS.md`, `.gitignore` et une description GitHub claire.
> 4. **Jamais de doublon** : vérifier `git log` et `HANDOFF.md` avant d'agir ; si arrêt en cours de route, laisser `WIP:` ou `HANDOFF.md`.

---

**Agents planifiés** (heures, rôle, en marche ou en pause) : [`AGENTS-PLANIFIES.md`](AGENTS-PLANIFIES.md) — à lire avant d'en créer un.

## 1. Projets actifs — automatisation, prospection et gestion

| Repo GitHub | Visibilité | Règles | Chemin local (PC) | Rôle & hébergement | Statut |
|---|---|---|---|---|---|
| [`canadaservcorp-tech/projects`](library/projects.md) | PUBLIC | `CLAUDE.md` + `AGENTS.md` + `GITHUB-RULES.md` | `…\devin\projects` | Registre central + règles GitHub pour tous les agents | Actif |
| [`canadaservcorp-tech/career-agent`](library/career-agent.md) | PRIVATE | `CLAUDE.md` + `AGENTS.md` | `…\devin\career-agent` | Scan emplois QC (GitHub Actions 7h05 + secours PC 9h05), scoring, lettres, auto-candidature, agent chat Railway (`candidate-agent`) | Actif |
| [`canadaservcorp-tech/outils-ventes`](library/outils-ventes.md) | PRIVATE | `CLAUDE.md` + `AGENTS.md` | `C:\Users\hisha\outils-ventes` | Prospection Entretien Laval / Atelier Sur Mesure, envois, suivi courriel ; un seul courriel du matin à 8 h (`matin/matin.py`, tâche Windows, à Hicham seulement, depuis 2026-12-24) | Actif |
| [`canadaservcorp-tech/sadaaalarz`](library/sadaaalarz.md) | PUBLIC | `CLAUDE.md` + `AGENTS.md` | `…\devin\sadaaalarz` | Journal trilingue ar/fr/en (`sadaalarz.com`, GitHub Pages, édition auto 6 h GitHub Actions + Al-Matraqa) | Live / Actif |
| [`canadaservcorp-tech/documents`](library/documents.md) | PRIVATE | `CLAUDE.md` + `AGENTS.md` (PR #1) | `…\devin\documents` | Bibliothèque privée des fichiers générés (`pdf/`, `excel/`, `word/`, `etudes/`, `apercus/`) | Actif |
| [`canadaservcorp-tech/entretien-laval-comptabilite`](library/entretien-laval-comptabilite.md) | PRIVATE | `CLAUDE.md` + `AGENTS.md` (PR #1) | — | Comptabilité Entretien Laval / Atelier Sur Mesure | Actif |

---

## 2. Sites web et applications en ligne

| Repo GitHub | Visibilité | Règles | Rôle & hébergement | Statut |
|---|---|---|---|---|
| [`canadaservcorp-tech/studio-sur-mesure-`](library/studio-sur-mesure-.md) | PRIVATE | `CLAUDE.md` + `AGENTS.md` (PR #85) | Atelier Sur Mesure (agence web bilingue + moteur B2A/MCP, Railway). Aperçus clients dans `public/apercu/<nom>/` — ex. **Plongée Apnée Atmosphère** (école PADI, fait par Devin 2026-10-29 : `apercu/plongee-apnee-atmosphere/` FR + `en.html` + démo admin `gestion.html`/`tableau.html` ; prix/dates = exemples ; rencontre client 2026-12-21). Claude : accès admin + push vérifiés 2026-12-20 | Live |
| [`canadaservcorp-tech/entretien-laval`](library/entretien-laval.md) | PUBLIC | `CLAUDE.md` + `AGENTS.md` (PR #56) | Entretien Laval / Chiffons ÉCO (`entretienlaval.ca`, Netlify) | Live |
| [`canadaservcorp-tech/bouclier-radon`](library/bouclier-radon.md) | PRIVATE | `CLAUDE.md` + `AGENTS.md` (PR #26) | Bouclier Radon (`bouclier-radon.com`, DNS GoDaddy) | Live |
| [`canadaservcorp-tech/trouvepro`](library/trouvepro.md) | PRIVATE | `CLAUDE.md` + `AGENTS.md` (PR #108) | TrouvePro (plateforme QC entrepreneurs RBQ + rencontres, Railway/Supabase) | Live |
| [`canadaservcorp-tech/yalla-nsafer`](library/yalla-nsafer.md) | PUBLIC | `CLAUDE.md` + `AGENTS.md` (PR #174) | Yalla Nsafer (conciergerie emploi/études/médical/immigration MENA + Tajamo3, Railway/Supabase) | Live |
| [`canadaservcorp-tech/Le-Gerondif`](library/Le-Gerondif.md) | PRIVATE | `CLAUDE.md` + `AGENTS.md` (PR #20) | Le Gérondif (construction, RBQ, inspection T.P.) | Live / Actif |
| [`canadaservcorp-tech/formation`](library/formation.md) | PUBLIC | `CLAUDE.md` + `AGENTS.md` (PR #1) | Site public formateur (protégé par mot de passe, `canadaservcorp-tech.github.io/formation/`) | Live |
| [`canadaservcorp-tech/formation-ancrage`](library/formation-ancrage.md) | PUBLIC | `CLAUDE.md` + `AGENTS.md` (PR #1) | Site formateur ancrage ouvert/noindex pour RBQ (`canadaservcorp-tech.github.io/formation-ancrage/`) | Live |
| [`canadaservcorp-tech/hicham-cv`](library/hicham-cv.md) | PUBLIC | `CLAUDE.md` + `AGENTS.md` (PR #1) | Site CV machine-readable (`canadaservcorp-tech.github.io/hicham-cv/`, GitHub Pages) | Live |
| [`canadaservcorp-tech/rajahammoud`](library/rajahammoud.md) | PUBLIC | `CLAUDE.md` + `AGENTS.md` (PR #1) | Site Dr Raja Hammoud (`rajahammoud.com`, GitHub Pages, DNS IONOS — garder MX/SPF/DKIM) | Live |
| `canadaservcorp-tech/raja-atelier` | PRIVATE | `CLAUDE.md` + `AGENTS.md` + `HANDOFF.md` | Atelier de Raja : espace privé (photos à approuver, factures, zips) | Live (`raja-atelier-production.up.railway.app`), à essayer par Hicham |
| [`canadaservcorp-tech/anchors-book-`](library/anchors-book-.md) | PUBLIC | `CLAUDE.md` + `AGENTS.md` (PR #13) | Site compagnon du livre *Anchor Bolt Field Guide* | Live |
| [`canadaservcorp-tech/agrivision`](library/agrivision.md) | PUBLIC | `CLAUDE.md` + `AGENTS.md` (PR #9) | AgriVision (`theagrivision.com`) | Live |
| [`canadaservcorp-tech/visioncore`](library/visioncore.md) | PRIVATE | `CLAUDE.md` + `AGENTS.md` (PR #4) | VisionCore (`www.vision-core.ca`, Railway) | Live |
| [`canadaservcorp-tech/temps-sauv---Time-Saver`](library/temps-sauv---Time-Saver.md) | PRIVATE | `CLAUDE.md` + `AGENTS.md` (PR #5) | Temps Sauvé / Time Saver (Railway) | Live |
| [`canadaservcorp-tech/ccl`](library/ccl.md) | PUBLIC | repo vide (0 commit) | Site Centre culturel libanais (CCL) — dépôt vide | En attente |
| [`canadaservcorp-tech/ccl-documents`](library/ccl-documents.md) | PRIVATE | `CLAUDE.md` + `AGENTS.md` (PR #1) | Documents privés CCL | Actif |

---

## 3. En pause / candidats à l'archivage (ne rien supprimer sans l'OK de Hicham)

| Repo GitHub | Visibilité | Rôle | Recommandation |
|---|---|---|---|
| [`canadaservcorp-tech/trade-market`](library/trade-market.md) | PUBLIC | Bot IBKR réel actif depuis 2026-12-30 : `micro/micro_live.py` (compte U28504291, ~50 $ CA, positions 10 $, passe 15 min, tâche `TradeMarketMicroLive`) | Actif |
| [`canadaservcorp-tech/sadaaalarz-preview`](library/sadaaalarz-preview.md) | PUBLIC | Ancien aperçu Sada Al Arz (remplacé par `sadaaalarz`) | Candidat archivage |
| [`canadaservcorp-tech/Anchor-Bolt-Guide-`](library/Anchor-Bolt-Guide-.md) | PRIVATE | Ancien repo livre (remplacé par `anchors-book-`) | Candidat archivage |
| [`canadaservcorp-tech/ccl-montreal`](library/ccl-montreal.md) | PRIVATE | Site du Centre Culturel Libanais, en ligne : https://lebaneseculturalcenter.ca (Netlify publie `main`) | Actif — ne pas archiver |
| [`canadaservcorp-tech/maison-benoit-labre`](library/maison-benoit-labre.md) | PUBLIC | Ancien projet ponctuel (oct. 2026) | Candidat archivage |
| [`canadaservcorp-tech/lotto`](library/lotto.md) | PUBLIC | Étude ponctuelle (sept. 2026) | Candidat archivage |

---

## Fichiers générés & données collectées

- **Fichiers partageables** (PDF, Excel, Word, études, dossiers) : déposer dans `canadaservcorp-tech/documents` (**PRIVATE**), jamais dans un repo public.
- **Emplois scannés (`career-agent`)** : local = `data/jobs.db` ; cloud = `export/jobs.json`, `export/runs.json`, `export/latest-scan.md` (mis à jour chaque matin).
- **Secrets** : jamais en git (`outils-ventes\.env`, `career-agent\chatbot\.env`, GitHub Actions Secrets, Railway Variables).

## Chaîne de commande

**Devin = orchestrateur + données centrales + infra/déploiements · Claude = exécuteur local.**
Voir `GITHUB-RULES.md` et les `CLAUDE.md` / `AGENTS.md` de chaque projet.
