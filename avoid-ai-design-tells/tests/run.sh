#!/usr/bin/env bash
# Regression test: every planted tell in pos/ fires; clean code in neg/ scores 0.
D="$(cd "$(dirname "$0")" && pwd)"
pos=$(bash "$D/../scripts/audit.sh" "$D/pos" | sed -n 's/^== summary: \([0-9]*\).*/\1/p')
neg=$(bash "$D/../scripts/audit.sh" "$D/neg" | sed -n 's/^== summary: \([0-9]*\).*/\1/p')
echo "pos ids: $pos (expect >= 28)   neg ids: $neg (expect 0)"
[ "$pos" -ge 28 ] && [ "$neg" -eq 0 ] && echo PASS || { echo FAIL; exit 1; }
