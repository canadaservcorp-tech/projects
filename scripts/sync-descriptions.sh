#!/usr/bin/env bash
# Sync clean one-line GitHub repository descriptions for all active canadaservcorp-tech repos.
# Requires a GitHub user session (`gh auth login`) or classic `repo` PAT with repo admin scope.
set -euo pipefail

declare -A DESCRIPTIONS=(
  ["projects"]="Central project registry and GitHub/agent rules for all canadaservcorp-tech repositories"
  ["career-agent"]="Québec job-search pipeline: daily scan, scoring, tailoring, auto-apply, and candidate chat agent"
  ["sadaaalarz"]="Trilingual online newspaper (AR/FR/EN) — sadaalarz.com (GitHub Pages + daily GitHub Actions)"
  ["documents"]="Private shared library of agent-generated deliverables (PDF, Excel, Word, studies)"
  ["entretien-laval-comptabilite"]="Private bookkeeping ledgers, invoices, and stock tracking for Entretien Laval / Chiffons ÉCO"
  ["studio-sur-mesure-"]="Atelier Sur Mesure — bilingual web agency site and B2A/MCP engine (ateliersurmesure.ca, Railway)"
  ["entretien-laval"]="Entretien Laval / Chiffons ÉCO — industrial wiping rags e-commerce site (entretienlaval.ca, Netlify)"
  ["bouclier-radon"]="Bouclier Radon — radon testing, mitigation, and concrete coring site (bouclier-radon.com)"
  ["trouvepro"]="TrouvePro — Québec RBQ contractor marketplace and rencontres platform (mytrouvepro.net, Railway/Supabase)"
  ["yalla-nsafer"]="Yalla Nsafer — trilingual MENA job/study/medical/immigration concierge + Tajamo3 (yallansafir.com, Railway)"
  ["Le-Gerondif"]="Le Gérondif — construction, RBQ, and T.P. inspection site and documents (Entretien Laval)"
  ["hicham-cv"]="Machine-readable CV site for Hicham Zein Eddine (canadaservcorp-tech.github.io/hicham-cv/)"
  ["anchors-book-"]="Companion website for Anchor Bolt Field Guide by Hicham Zein Eddine (GitHub Pages)"
  ["agrivision"]="AgriVision — AI agricultural monitoring system and website (theagrivision.com)"
  ["visioncore"]="VisionCore — corporate website (www.vision-core.ca, Railway)"
  ["temps-sauv---Time-Saver"]="Temps Sauvé / Time Saver — SME document data-entry automation demo (Atelier Sur Mesure, Railway)"
  ["ccl"]="Centre Culturel Libanais (CCL) — public website repository"
  ["ccl-documents"]="Private document archive for Centre Culturel Libanais (CCL) and Tadamoun Wa Tanmia (TWT)"
)

for repo in "${!DESCRIPTIONS[@]}"; do
  echo "Updating description: canadaservcorp-tech/$repo"
  gh repo edit "canadaservcorp-tech/$repo" --description "${DESCRIPTIONS[$repo]}"
done
echo "Done."
