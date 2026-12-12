#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl
# shellcheck shell=bash

set -u

curl_args=()
domains=()

for arg in "$@"; do
  case "$arg" in
    --staging)
      # Let's Encrypt's staging CA is not in the system trust store.
      curl_args+=(--insecure)
      ;;
    -h | --help)
      echo "Usage: $(basename "$0") [--staging] <domain>..."
      exit 0
      ;;
    -*)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
    *)
      domains+=("$arg")
      ;;
  esac
done

if ((${#domains[@]} == 0)); then
  echo "Usage: $(basename "$0") [--staging] <domain>..." >&2
  exit 1
fi

for domain in "${domains[@]}"; do
  printf '\n\033[1;36m→ https://%s:8443\033[0m\n' "$domain"
  # Route domains to the local VM while keeping TLS SNI and hostname verification intact.
  curl -sS "${curl_args[@]}" --resolve "$domain:8443:127.0.0.1" -w '\n' "https://$domain:8443"
done
