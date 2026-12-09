#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl openssl
# shellcheck shell=bash

set -u

curl_args=()
positional=()

for arg in "$@"; do
  case "$arg" in
    --staging)
      # Let's Encrypt's staging CA is not in the system trust store.
      curl_args+=(--insecure)
      ;;
    -h | --help)
      echo "Usage: $(basename "$0") [--staging] [domain]"
      exit 0
      ;;
    -*)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
    *)
      positional+=("$arg")
      ;;
  esac
done

if ((${#positional[@]} > 1)); then
  echo "Too many arguments." >&2
  exit 1
fi

domain="${positional[0]:-foobarbaz.duckdns.org}"

printf '\n\033[1;36m→ https://%s:8443\033[0m\n' "$domain"
curl -sS "${curl_args[@]}" -w '\n' \
  --resolve "$domain:8443:127.0.0.1" \
  "https://$domain:8443"

printf '\n\033[1;36m→ Certificate for %s\033[0m\n' "$domain"
openssl s_client \
  -servername "$domain" \
  -connect localhost:8443 \
  </dev/null 2>/dev/null |
  openssl x509 -noout -text
