# Agents planifiés de Hicham

Mis à jour : 2026-12-24. **À lire avant de créer un agent** (Devin et Claude), et à mettre à jour à chaque ajout, pause ou changement d'heure.

Règles pour tous : aucun courriel à un client sans l'OK de Hicham ; résumés à Hicham seulement ; chaque passage laisse une trace (journal, historique ou courriel) ; une section par entreprise.

## En marche

| Équipe | Agent | Heure (Montréal) | Où | Travail |
|---|---|---|---|---|
| Clients | **Agents du matin 8h** | 8 h, chaque jour | GitHub Actions (`outils-ventes`) | Un seul courriel : Bouclier Radon, Atelier Sur Mesure, Entretien Laval, appels d'offres, problèmes des autres agents |
| Clients | Rapports des visites d'IA | vers 8 h 08, chaque jour | Serveur du site Atelier (Railway) | Visites et demandes venues des IA, Bouclier et Chiffons ÉCO |
| Appels d'offres | SEAO veille quotidienne | 6 h 47, chaque jour | Nuage Claude | Chiffons et Gérondif ; remplit le classeur. Repris dans le courriel de 8 h |
| Appels d'offres | Radon et pyrite | dans « Agents du matin 8h » | GitHub Actions (`outils-ventes`) | SEAO en direct, CanadaBuys, actualités |
| Veille | Occasions radon | 4 h, chaque jour | Nuage Claude | Programmes des villes, demandes, actualités |
| Veille | Immigration | 4 h, chaque jour | Nuage Claude | Changements de règles, Canada et Québec |
| Veille | Marché de la construction | 6 h 10, chaque jour | Nuage Claude | Entreprises à vendre ou en faillite |
| Emplois | Recherche d'emplois | 7 h 05, chaque jour | GitHub Actions (`career-agent`) | Recherche, note, lettres, courriel |
| Emplois | Recherche d'emplois, secours | 9 h 05, chaque jour | PC (`career-agent-daily-scan`) | N'envoie que si GitHub n'a pas envoyé ; refait la page emplois du journal |
| Emplois | Tableau de bord de l'agent CV | 7 h 58, chaque jour | App Claude (`agent-dashboard-refresh`) | Met à jour les statistiques |
| Journal | Édition Sada Al-Arz | vers 6 h, chaque jour | GitHub Actions (`sadaaalarz`) | Édition du jour |
| Journal | Al-Matraqa | toutes les 15 min | PC (`sadaaalarz-matraqa-poll`) | Publie les notes reçues par courriel |
| Journal | Infolettre | dimanche 9 h | PC (`sadaaalarz-weekly-digest`) | Résumé de la semaine aux abonnés |
| À part | Bourse, exercice | 9 h 30, lun.-ven. | PC (`TradeMarketMicroPaper`) | Argent fictif seulement |

## En pause (ne pas réactiver sans l'OK de Hicham)

| Agent | Raison |
|---|---|
| Bouclier Radon - agent du matin 8h ; Atelier Sur Mesure - agent du matin 8h10 ; Entretien Laval - suivi 8h20 ; Bouclier Radon - appels offres 8h30 | Remplacés par « Agents du matin 8h » le 2026-12-24 |
| Envoi quotidien nouveaux prospects (app Claude) | Liste vide depuis le 2026-12-02 ; attend une nouvelle liste approuvée |
| Bouclier Radon - courtiers 9h ; Atelier Sur Mesure - envoi quotidien ; Sante - envoi quotidien 9h | Envois en pause depuis le 2026-12-23 |
| career-agent-alert | En pause |
| sadaaalarz-auto-articles | Remplacé par GitHub Actions |

## Encore sur le PC (Hicham veut tout sans PC, 2026-12-24)

« Agents du matin 8h » tourne sur GitHub depuis le 2026-12-24 ; la tâche Windows du même nom est désactivée, ne pas la réactiver.

Tout est préparé et éteint ; le PC fait encore ces travaux. Accord de Devin à avoir avant de fusionner dans `sadaaalarz` et `career-agent`.

| Agent | Préparé dans | Pour l'allumer |
|---|---|---|
| Al-Matraqa | [sadaaalarz PR 4](https://github.com/canadaservcorp-tech/sadaaalarz/pull/4) | Clé Gmail dans `sadaaalarz`, variable `MATRAQA_NUAGE` |
| Page emplois du journal | même PR | Clé de lecture de `career-agent`, variable `EMPLOIS_NUAGE` |
| Infolettre du dimanche | [outils-ventes PR 4](https://github.com/canadaservcorp-tech/outils-ventes/pull/4), après celle du journal | Variable `INFOLETTRE_NUAGE`, aucune clé |
| Tableau de bord de l'agent CV | [career-agent PR 7](https://github.com/canadaservcorp-tech/career-agent/pull/7) + tâche Claude dans le nuage (éteinte) | Activer la tâche, désactiver celle de l'app |
| Bourse, exercice | [trade-market PR 17](https://github.com/canadaservcorp-tech/trade-market/pull/17) | État du PC sur la branche `micro-etat`, variable `MICRO_NUAGE`, aucune clé |

Toujours désactiver la tâche du PC avant d'allumer.
