#!/usr/bin/env bash
# The Real Deal Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/therealdeal/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://therealdeal.com/national/2026/12/05/housing-notes-your-mortgage-rate-has-a-hyperscaler-problem/
