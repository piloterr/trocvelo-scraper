#!/usr/bin/env bash
# Troc-Vélo Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/trocvelo/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.troc-velo.com/fr-fr/annonce/bh-aerolight-chrono-4314078
