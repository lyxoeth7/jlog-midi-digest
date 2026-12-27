#!/usr/bin/env sh
set -eu
unit="${MIDI_UNIT:-midi-bridge.service}"
cap="${MAX_LINES:-40}"
journalctl -u "$unit" -p err --no-pager -o cat | head -n "$cap"