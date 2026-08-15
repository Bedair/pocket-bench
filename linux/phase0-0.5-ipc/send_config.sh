#!/usr/bin/env bash
# Phase 0 / task 0.5 -- sends a config blob to the running Pocket-Bench
# app over SSH, no reflash, no app restart. Usage:
#   ./send_config.sh off|heart|blink [board-host] [ssh-key]
set -euo pipefail

PATTERN="${1:?usage: send_config.sh <off|heart|blink> [host] [key]}"
HOST="${2:-uno-q-test.local}"
KEY="${3:-$HOME/.ssh/id_ed25519_unoq}"

ssh -i "$KEY" "arduino@${HOST}" \
    "echo '{\"pattern\": \"${PATTERN}\"}' > ~/ArduinoApps/pocket-bench/python/config.json"

echo "Sent pattern=${PATTERN} to ${HOST}"
