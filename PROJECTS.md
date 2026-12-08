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

| Projet | Chemin local | Repo GitHub | Règles | Rôle | Statut |
|---|---|---|---|---|---|
| career-agent | `C:\Users\hisha\OneDrive\سطح المكتب\hisham\devin\career-agent` | canadaservcorp-tech/career-agent | CLAUDE.md + AGENTS.md | Scan emplois QC, scoring, lettres, site CV + agent chat Railway | Actif — scan 7h05 quotidien |
| outils-ventes | `C:\Users\hisha\outils-ventes` | canadaservcorp-tech/outils-ventes | CLAUDE.md + AGENTS.md | Prospection Entretien Laval / Chiffons ÉCO | Actif |
| hicham-cv (site) | `…\career-agent\site` | canadaservcorp-tech/hicham-cv | dans career-agent | Site CV machine-readable GitHub Pages | Live |

## Chaîne de commande

**Devin = orchestrateur + données centrales · Claude = exécuteur.** Voir les
CLAUDE.md/AGENTS.md des projets. Hicham approuve tout envoi/changement de règle.
