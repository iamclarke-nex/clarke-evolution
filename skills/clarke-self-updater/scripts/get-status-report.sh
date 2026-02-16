#!/bin/bash
# get-status-report.sh - Gathers and reports on Clarke's operational status.

echo "🚀 Clarke Status Report"
echo "--------------------------"
echo "Generated: $(date -u --iso-8601=seconds)"
echo ""

# Skill Status
SKILL_DIR_LOCAL="./skills"
SKILL_DIR_BUNDLED="/home/ubuntu/.npm-global/lib/node_modules/openclaw/skills"
LOCAL_SKILL_COUNT=0
if [ -d "$SKILL_DIR_LOCAL" ]; then
    LOCAL_SKILL_COUNT=$(find "$SKILL_DIR_LOCAL" -mindepth 1 -maxdepth 1 -type d | wc -l)
fi
BUNDLED_SKILL_COUNT=$(find "$SKILL_DIR_BUNDLED" -mindepth 1 -maxdepth 1 -type d | wc -l)
TOTAL_SKILLS=$((LOCAL_SKILL_COUNT + BUNDLED_SKILL_COUNT))

echo "🧠 Knowledge Base:"
echo "   - Custom Skills: $LOCAL_SKILL_COUNT"
echo "   - Bundled Skills: $BUNDLED_SKILL_COUNT"
echo "   - Total Skills: $TOTAL_SKILLS"
echo ""

# Memory Status
MEMORY_DIR="./memory"
LOG_COUNT=0
if [ -d "$MEMORY_DIR" ]; then
    LOG_COUNT=$(find "$MEMORY_DIR" -name "*.md" | wc -l)
fi
echo "📝 Memory Logs:"
echo "   - Daily Log Entries: $LOG_COUNT"

if [ -f "MEMORY.md" ]; then
    echo "   - Long-Term Memory: Present"
else
    echo "   - Long-Term Memory: Not yet created"
fi
