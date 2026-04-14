#!/bin/bash
# session-stop.sh — Save session state on session end

PROJECT_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
STATE_FILE="$PROJECT_ROOT/production/session-state/active.md"

# If active state exists, add timestamp
if [ -f "$STATE_FILE" ]; then
    echo "" >> "$STATE_FILE"
    echo "---" >> "$STATE_FILE"
    echo "Session ended: $(date '+%Y-%m-%d %H:%M:%S')" >> "$STATE_FILE"
fi

echo "Session state saved. Run /start in next session to resume."
