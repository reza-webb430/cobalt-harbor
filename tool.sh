#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: bash tool.sh NAME [NAME ...]\nCheck that each environment variable is nonempty.\n'
}

if [[ $# -eq 0 ]]; then
  usage >&2
  exit 2
fi
if [[ $# -eq 1 && ( $1 == --help || $1 == -h ) ]]; then
  usage
  exit 0
fi

for name in "$@"; do
  if [[ ! $name =~ ^[a-zA-Z_][a-zA-Z0-9_]*$ ]]; then
    printf 'Invalid variable name: %q\n' "$name" >&2
    exit 2
  fi
done

missing=0
for name in "$@"; do
  if [[ -z ${!name-} ]]; then
    printf 'Missing or empty: %s\n' "$name" >&2
    missing=1
  fi
done

exit "$missing"
