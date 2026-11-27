#!/usr/bin/env bash
set -euo pipefail

CONFIG_FILE="config/webserver.conf"

if [ ! -f "$CONFIG_FILE" ]; then
  echo "ERROR: Configuration file '$CONFIG_FILE' does not exist." >&2
  exit 1
fi

if [ ! -s "$CONFIG_FILE" ]; then
  echo "ERROR: Configuration file '$CONFIG_FILE' is empty." >&2
  exit 1
fi

if ! grep -Eq 'server|listen|port' "$CONFIG_FILE"; then
  echo "ERROR: Missing required keyword ('server', 'listen', or 'port') in '$CONFIG_FILE'." >&2
  exit 1
fi

echo "OK: Configuration file '$CONFIG_FILE' passed basic checks."
exit 0
