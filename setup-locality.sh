#!/usr/bin/env bash
# Walks a sandbox through connecting and mounting a Notion workspace via Locality.
set -euo pipefail

CONNECTION_NAME="${LOCALITY_CONNECTION_NAME:-notion-main}"
MOUNT_PATH="${LOCALITY_MOUNT_PATH:-$HOME/Locality/$CONNECTION_NAME}"

if ! command -v loc >/dev/null 2>&1; then
  echo "error: 'loc' is not installed. Install Locality first (see docs.locality.dev/install)." >&2
  exit 1
fi

if loc connections --json | grep -q "\"$CONNECTION_NAME\""; then
  echo "Connection '$CONNECTION_NAME' already exists, skipping OAuth."
else
  echo "Connecting to Notion (this opens a browser for OAuth)..."
  loc connect notion --name "$CONNECTION_NAME"
fi

if [ -d "$MOUNT_PATH" ] && loc status "$MOUNT_PATH" >/dev/null 2>&1; then
  echo "Mount already exists at $MOUNT_PATH, skipping."
else
  echo "Mounting Notion workspace at $MOUNT_PATH..."
  mkdir -p "$MOUNT_PATH"
  loc mount notion "$MOUNT_PATH" --workspace --projection plain-files --connection "$CONNECTION_NAME"
fi

echo "Pulling latest content..."
loc pull "$MOUNT_PATH"

echo "Done. Notion is mounted at $MOUNT_PATH"
