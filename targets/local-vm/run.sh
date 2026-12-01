#!/usr/bin/env bash

set -eu

cd "$(dirname "$0")"

./result/bin/run-nixos-vm
