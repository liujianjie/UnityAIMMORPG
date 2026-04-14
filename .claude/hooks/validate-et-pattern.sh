#!/bin/bash
# validate-et-pattern.sh — Check ET framework patterns after file Write/Edit
# Triggered by PostToolUse on Write|Edit

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | grep -o '"file_path":"[^"]*"' | head -1 | sed 's/"file_path":"//;s/"//')

# Only check C# files in ET code directories
if ! echo "$FILE_PATH" | grep -q '\.cs$'; then
    exit 0
fi

# Skip Core and ThirdParty (not our code)
if echo "$FILE_PATH" | grep -qE '(Core/|ThirdParty/)'; then
    exit 0
fi

# Check: Component files should not have method bodies with logic
if echo "$FILE_PATH" | grep -qE '(Model/|Share/Model/)' && echo "$FILE_PATH" | grep -q "Component"; then
    if [ -f "$FILE_PATH" ]; then
        # Look for methods with bodies (not just property getters/setters)
        METHOD_BODIES=$(grep -n 'public.*void\|public.*bool\|public.*int\|public.*float\|public.*string' "$FILE_PATH" 2>/dev/null | grep -v 'get;\|set;\|=>' | head -3 || true)
        if [ -n "$METHOD_BODIES" ]; then
            echo "WARNING: Component file appears to contain logic methods:"
            echo "$METHOD_BODIES"
            echo ""
            echo "ET Rule: Components should only contain data fields. Move logic to a System in the Hotfix layer."
        fi
    fi
fi

# Check: Hotfix should not reference ModelView
if echo "$FILE_PATH" | grep -qE 'Hotfix/' && ! echo "$FILE_PATH" | grep -q 'HotfixView/'; then
    if [ -f "$FILE_PATH" ]; then
        MV_REF=$(grep -n 'using.*ModelView\|ModelView\.' "$FILE_PATH" 2>/dev/null | head -3 || true)
        if [ -n "$MV_REF" ]; then
            echo "ERROR: Hotfix code references ModelView — this breaks ET's layer separation!"
            echo "$MV_REF"
            echo ""
            echo "ET Rule: Hotfix (logic) must not depend on ModelView (Unity display). Use events for communication."
        fi
    fi
fi

exit 0
