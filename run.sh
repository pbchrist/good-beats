#!/bin/bash
# Good Beats — one command to generate a new story
# Usage: ./run.sh [seed]
#   ./run.sh                    # random seed
#   ./run.sh "my-seed-name"     # reproducible story
#   ./run.sh "my-seed-name" json # JSON output

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SEED="${1:-}"
MODE="${2:-markdown}"

if [ -n "$SEED" ]; then
    python3 "$SCRIPT_DIR/good-beats-engine/narrative_engine.py" "$SEED" "$MODE"
else
    # Random seed from /dev/urandom
    SEED=$(cat /dev/urandom | tr -dc 'a-z0-9' | fold -w 12 | head -n 1)
    python3 "$SCRIPT_DIR/good-beats-engine/narrative_engine.py" "$SEED" "$MODE"
fi
