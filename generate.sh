#!/usr/bin/env bash
set -euo pipefail

FORMAT="10digit"
for arg in "$@"; do
  case "$arg" in
    --e164) FORMAT="e164" ;;
    --e164-with-plus) FORMAT="e164plus" ;;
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

DISPLAY_NAME="$(grep -E '^DISPLAY_NAME=' "$ENV_FILE" | cut -d'=' -f2- || true)"

echo -e "Fetching numbers from ClearlyIP...\n"

RESPONSE="$(curl -s -f -H "X-Token: $CLEARLYIP_API_KEY" \
  "https://unity.clearlyip.com/trunking/v1/number")"

case "$FORMAT" in
  10digit)   NUMBERS="$(echo "$RESPONSE" | jq -r '.[].E164 | tostring | .[1:]')" ;;
  e164)      NUMBERS="$(echo "$RESPONSE" | jq -r '.[].E164 | tostring')" ;;
  e164plus)  NUMBERS="$(echo "$RESPONSE" | jq -r '.[].E164 | "+\(.)"')" ;;
esac

if [[ -n "$DISPLAY_NAME" ]]; then
  OUTPUT_FILE="$SCRIPT_DIR/numbers.csv"
  {
    echo "Phone Number,Display Name"
    echo "$NUMBERS" | sed "s/$/,$DISPLAY_NAME/"
  } > "$OUTPUT_FILE"
else
  OUTPUT_FILE="$SCRIPT_DIR/numbers.txt"
  echo "$NUMBERS" > "$OUTPUT_FILE"
fi

COUNT="$(echo "$NUMBERS" | wc -l)"
echo -e "Done! Wrote $COUNT numbers to:\n\n$OUTPUT_FILE\n"
