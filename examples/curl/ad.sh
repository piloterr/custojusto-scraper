#!/usr/bin/env bash
# CustoJusto Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/custojusto/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.custojusto.pt/aveiro/imobiliario/apartamentos/apartamento-t3-em-pacos-de-bra-45586574
