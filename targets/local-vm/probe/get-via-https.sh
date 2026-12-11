#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl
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

if ((${#positional[@]} == 1)); then
  domain="${positional[0]}"
  printf '\n\033[1;36m→ https://%s:8443\033[0m\n' "$domain"
  curl -sS "${curl_args[@]}" -w '\n' \
    --resolve "$domain:8443:127.0.0.1" \
    "https://$domain:8443"
  exit 0
fi

request() {
  printf '\n\033[1;36m→ %s\033[0m\n' "$1"
  curl -sS "${curl_args[@]}" -w '\n' "$1"
}

request https://localhost:8443
request https://127.0.0.1:8443

# This will fail because ["Currently QEMU supports only IPv4 forwarding."](https://github.com/NixOS/nixpkgs/blob/0065b2d636400bab7f9c8c9cd30b8a94fa435fa5/nixos/modules/virtualisation/qemu-vm.nix#L734). Also see the corresponding [issue](https://gitlab.com/qemu-project/qemu/-/work_items/2876).
printf '\n\033[33m↓ Expected to fail: QEMU only supports IPv4 forwarding.\033[0m'
request 'https://[::1]:8443'
