#!/usr/bin/env nix-shell
#!nix-shell -i bash -p openssl
# shellcheck shell=bash

openssl s_client \
  -showcerts \
  -servername localhost \
  -connect localhost:8443 \
  </dev/null 2>/dev/null |
  openssl x509 -inform pem -noout -text
