#!/usr/bin/env nix-shell
#!nix-shell -i bash -p openssl
# shellcheck shell=bash

set -u

positional=()

for arg in "$@"; do
  case "$arg" in
    -h | --help)
      echo "Usage: $(basename "$0") [domain]"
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

domain="${positional[0]:-localhost}"

printf '\n\033[1;36m→ Certificate for %s\033[0m\n' "$domain"
openssl s_client \
  -servername "$domain" \
  -connect localhost:8443 \
  </dev/null 2>/dev/null |
  openssl x509 -noout -text
