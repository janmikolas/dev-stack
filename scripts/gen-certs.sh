#!/usr/bin/env bash
set -euo pipefail

cert_dir="traefik/certs"
domains_file="traefik/domains.txt"

if ! command -v mkcert >/dev/null 2>&1; then
  echo "mkcert not found. Install mkcert and run 'mkcert -install' once." >&2
  exit 1
fi

if [ ! -f "$domains_file" ]; then
  echo "File $domains_file does not exist." >&2
  exit 1
fi

mkdir -p "$cert_dir"

# Nacti domeny, ignoruj prazdne radky a komentare
mapfile -t domains < <(
  sed -e 's/#.*$//' -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' "$domains_file" | awk 'NF'
)

if [ ${#domains[@]} -eq 0 ]; then
  echo "Domain list is empty in $domains_file." >&2
  exit 1
fi

mkcert \
  -cert-file "$cert_dir/localhost.crt" \
  -key-file "$cert_dir/localhost.key" \
  "${domains[@]}"

echo "Done: $cert_dir/localhost.crt and $cert_dir/localhost.key"
