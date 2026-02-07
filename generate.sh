#!/usr/bin/env bash
set -euo pipefail

E164_PLUS=false
for arg in "$@"; do
  case "$arg" in
    --e164-with-plus) E164_PLUS=true ;;
    *) echo "Unknown argument: $arg" >&2; exit 1 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/.env"

if [[ ! -f "$ENV_FILE" ]]; then
  echo -e "Error: .env file not found at $ENV_FILE\n" >&2
  exit 1
fi

CLEARLYIP_API_KEY="$(grep -E '^CLEARLYIP_API_KEY=' "$ENV_FILE" | cut -d'=' -f2-)"

if [[ -z "$CLEARLYIP_API_KEY" ]]; then
  echo -e "Error: CLEARLYIP_API_KEY is empty or missing in .env\n" >&2
  exit 1
fi

echo -e "Fetching numbers from ClearlyIP...\n"

RESPONSE="$(curl -s -f -H "X-Token: $CLEARLYIP_API_KEY" \
  "https://unity.clearlyip.com/trunking/v1/number")"

OUTPUT_FILE="$SCRIPT_DIR/numbers.txt"

if [[ "$E164_PLUS" == true ]]; then
  echo "$RESPONSE" | jq -r '.[].E164 | "+\(.)"' > "$OUTPUT_FILE"
else
  echo "$RESPONSE" | jq -r '.[].E164 | tostring' > "$OUTPUT_FILE"
fi

COUNT="$(wc -l < "$OUTPUT_FILE")"
echo -e "Done! Wrote $COUNT numbers to:\n\n$OUTPUT_FILE\n"
