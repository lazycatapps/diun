#!/bin/sh
set -eu

log_file="${1:-/data/diun-notify.log}"
timestamp="$(date -u '+%Y-%m-%dT%H:%M:%SZ')"

{
  printf '---\n'
  printf 'timestamp: %s\n' "$timestamp"
  printf 'status: %s\n' "${DIUN_ENTRY_STATUS:-unknown}"
  printf 'image: %s\n' "${DIUN_ENTRY_IMAGE:-unknown}"
  printf 'provider: %s\n' "${DIUN_ENTRY_PROVIDER:-unknown}"
  printf 'digest: %s\n' "${DIUN_ENTRY_DIGEST:-unknown}"
  printf 'platform: %s\n' "${DIUN_ENTRY_PLATFORM:-unknown}"
  printf 'hostname: %s\n' "${DIUN_HOSTNAME:-unknown}"
} >> "$log_file"
