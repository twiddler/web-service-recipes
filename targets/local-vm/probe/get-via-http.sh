#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl
# shellcheck shell=bash

request() {
  printf '\n\033[1;36m→ %s\033[0m\n' "$1"
  curl -sS -w '\n' "$1"
}

info() {
  printf '\n\033[33m↓ %s\033[0m' "$1"
}

request http://localhost:8080
request http://127.0.0.1:8080

# This will fail because ["Currently QEMU supports only IPv4 forwarding."](https://github.com/NixOS/nixpkgs/blob/0065b2d636400bab7f9c8c9cd30b8a94fa435fa5/nixos/modules/virtualisation/qemu-vm.nix#L734). Also see the corresponding [issue](https://gitlab.com/qemu-project/qemu/-/work_items/2876).
info 'Expected to fail: QEMU only supports IPv4 forwarding.'
request 'http://[::1]:8080'
