#!/bin/bash
# check-skill-updates.sh - Checks for updates to all installed ClawHub skills.

echo "🔎 Checking for skill updates via ClawHub..."
echo ""

# The --no-input flag prevents it from asking for confirmation
# The command will list available updates.
clawhub update --all --no-input
