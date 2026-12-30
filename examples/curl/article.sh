#!/usr/bin/env bash
# The Real Deal Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/therealdeal/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://therealdeal.com/new-york/2026/12/24/hochul-signs-data-center-bill-extending-moratorium/
