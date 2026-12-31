# Trade Market — Personal Investment / Questrade Bot

> **Back to Library:** [README.md](../README.md) · [PROJECTS.md](../PROJECTS.md) · [GITHUB-RULES.md](../GITHUB-RULES.md)

| Field | Value |
|---|---|
| **Repository** | [`canadaservcorp-tech/trade-market`](https://github.com/canadaservcorp-tech/trade-market) |
| **Visibility** | `PUBLIC` |
| **Status** | Actif — trading réel IBKR |
| **Live URL / Target** | https://github.com/canadaservcorp-tech/trade-market |
| **Hosting / DNS** | Local PC + TWS (IBKR) |
| **Local PC Path** | `C:\Users\hisha\trade-market` |
| **Agent Rules** | Voir ci-dessous |

## Role
Personal investment bot — Questrade (code existant) + IBKR live.

## État au 2026-12-30 — bot réel en marche
- **`micro/micro_live.py`** trade le vrai compte IBKR `U28504291` (~50 $ CA).
- Règle : achat creux ≥5 % sous le haut 10 j ; vente +8 % / −8 % / 15 j.
- Positions ~10 $ CA fractionnées **US** (SPY/QQQ/AAPL/MSFT/NVDA/AMD/SOFI/
  F/PLTR) — CIRO 3200 interdit les ordres API sur titres TSX ; conversion
  CAD→USD auto ~0,03 %. Max 3, coussin 15 $, ≤4 ordres/jour.
- Tâche Windows `TradeMarketMicroLive` : `run_live.bat --once` toutes les
  15 min, lun-ven 9h30-16h. Journal `micro/micro_live.log`, trades
  `micro/live_trades.csv`, état `micro/live_state.json`.
- **Courriel quotidien** : tâche `TradeMarketMicroMail` (lun-ven 16 h 45,
  `micro/daily_mail.py` → Resend `info@entretienlaval.ca` →
  canada.servcorp@gmail.com) : valeur totale, profit réalisé, latent, frais.
- **Revue tous les 10 jours** : tâche `TradeMarketMicroReview` (17 h) écrit
  `micro/reviews/revue_AAAA-MM-JJ.txt` (P&L net, frais, taux de gain, vs
  XEQT.TO, observations). Analyse → propositions de réglages → OK de Hicham
  requis avant tout changement de `live_config.py`.
- Sécurité : `live_config.py` → `DRY_RUN` + `ALLOW_LIVE` (les deux requis
  pour du réel) ; kill switch = fichier `micro/KILL_SWITCH_MICRO`.
- **TWS doit être ouvert + connecté** pendant les heures de marché (port
  7496, API activée, Read-Only DÉCOCHÉ). Reconnexion quotidienne requise.

## Key Files & Folders
`bot.py`/`ibkr.py`/`rotation.py` (rotation mensuelle), `micro/` (micro_paper
= simulation, micro_live = réel), `check_ibkr.py` (test connexion lecture).

## Rules & Notes
Never commit Questrade refresh tokens (`token.json`) — PUBLIC repo.
Ordres réels : jamais sans OK explicite de Hicham.
