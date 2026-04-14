#!/bin/bash
# session-start.sh — Load project context on session start

PROJECT_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
STATE_FILE="$PROJECT_ROOT/production/session-state/active.md"

echo "=== MMORPG Project Session Start ==="

# Check for active session state (crash recovery)
if [ -f "$STATE_FILE" ]; then
    echo ""
    echo "[SESSION RECOVERY] Found active.md from previous session:"
    echo "---"
    head -20 "$STATE_FILE"
    echo "---"
    echo "Read full state with: Read production/session-state/active.md"
    echo ""
fi

# Show current branch
if git rev-parse --git-dir > /dev/null 2>&1; then
    BRANCH=$(git branch --show-current 2>/dev/null || echo "unknown")
    echo "Branch: $BRANCH"

    # Show uncommitted changes count
    CHANGES=$(git status --porcelain 2>/dev/null | wc -l)
    if [ "$CHANGES" -gt 0 ]; then
        echo "Uncommitted changes: $CHANGES files"
    fi
fi

# Check project setup state
echo ""
echo "Project State:"
[ -d "$PROJECT_ROOT/Unity/Assets" ] && echo "  [x] Unity project" || echo "  [ ] Unity project (run /setup-engine)"
[ -d "$PROJECT_ROOT/Unity/Assets/Scripts/Core" ] && echo "  [x] ET Framework" || echo "  [ ] ET Framework (run /setup-et)"
[ -f "$PROJECT_ROOT/Unity/Packages/manifest.json" ] && grep -q "hybridclr" "$PROJECT_ROOT/Unity/Packages/manifest.json" 2>/dev/null && echo "  [x] HybridCLR" || echo "  [ ] HybridCLR (run /setup-hotfix)"
[ -d "$PROJECT_ROOT/Tools/Luban/Datas" ] && echo "  [x] Luban configs" || echo "  [ ] Luban (run /setup-hotfix)"

echo ""
echo "Run /start for guided onboarding or /help for commands."
