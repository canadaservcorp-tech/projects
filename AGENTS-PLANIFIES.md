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

Accord de Devin transmis par Hicham le 2026-12-24 ; les quatre PR sont fusionnées.

| Agent | État | Où |
|---|---|---|
| Infolettre du dimanche | **Sur GitHub** ; tâche Windows désactivée | `outils-ventes`, `infolettre.yml`, variable `INFOLETTRE_NUAGE` |
| Bourse, exercice | **Sur GitHub** ; tâche Windows désactivée | `trade-market`, `micro-paper.yml`, état sur la branche `micro-etat` |
| Tableau de bord de l'agent CV | **Tâche Claude dans le nuage, 8 h 45** ; tâche de l'app désactivée | chiffres gardés par le scan de 7 h 05 sur `cloud-state` |
| Al-Matraqa | Encore sur le PC : attend la clé Gmail | `sadaaalarz`, `matraqa.yml`, variable `MATRAQA_NUAGE` |
| Page emplois du journal | Encore sur le PC : attend la clé `CAREER_READ_TOKEN` | `sadaaalarz`, `page-emplois.yml`, variable `EMPLOIS_NUAGE` |

Ne pas réactiver une tâche désactivée du PC. Toujours désactiver celle du PC avant d'allumer.
