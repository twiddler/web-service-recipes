#!/usr/bin/env bash

set -eu

if [ $# -ne 1 ]; then
  echo "Usage: $0 <example>" >&2
  echo "Available examples:" >&2
  ls "$(dirname "$0")/../../examples" >&2
  exit 1
fi

example="$1"

cd "$(dirname "$0")"

nixos-rebuild build-vm --flake "../../#${example}/local-vm"
