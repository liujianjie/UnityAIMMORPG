#!/bin/bash
# validate-commit.sh — Pre-commit validation for git commit commands
# Triggered by PreToolUse on Bash commands

# Only run for git commit commands
INPUT=$(cat)
COMMAND=$(echo "$INPUT" | grep -o '"command":"[^"]*"' | head -1 | sed 's/"command":"//;s/"//')

if ! echo "$COMMAND" | grep -q "git commit"; then
    exit 0
fi

# Check for hardcoded game values in staged files
STAGED_CS=$(git diff --cached --name-only --diff-filter=ACM 2>/dev/null | grep '\.cs$' || true)

if [ -n "$STAGED_CS" ]; then
    # Check for common magic number patterns in game code (not in Core/)
    GAME_FILES=$(echo "$STAGED_CS" | grep -v "Core/" | grep -v "ThirdParty/" || true)

    if [ -n "$GAME_FILES" ]; then
        MAGIC_NUMBERS=$(echo "$GAME_FILES" | xargs grep -n '[^a-zA-Z]= *[0-9]\{2,\}[^.0-9]' 2>/dev/null | grep -v "const " | grep -v "Config\." | grep -v "//" | head -5 || true)

        if [ -n "$MAGIC_NUMBERS" ]; then
            echo "WARNING: Possible hardcoded game values found (should be in Luban config):"
            echo "$MAGIC_NUMBERS"
            echo ""
            echo "If these are intentional constants, add 'const' keyword or a comment."
        fi
    fi
fi

exit 0
