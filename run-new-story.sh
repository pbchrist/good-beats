#!/bin/bash
# Generate a new story and save it to good-beats/ directory
# Usage: ./run-new-story.sh [seed-name]
#   If no seed, generates a random one

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SEED="${1:-$(cat /dev/urandom | tr -dc 'a-z' | fold -w 8 | head -n 1)}"
FILEPATH="$SCRIPT_DIR/${SEED}.md"

echo "Generating story: $SEED"
python3 "$SCRIPT_DIR/good-beats-engine/narrative_engine.py" "$SEED" markdown > "$FILEPATH"
echo "Saved to: $FILEPATH"
echo ""
echo "Theme: $(grep -A1 'Theme:' "$FILEPATH" | head -1 | sed 's/.*\*\*\(.*\)\*\*.*/\1/')"
