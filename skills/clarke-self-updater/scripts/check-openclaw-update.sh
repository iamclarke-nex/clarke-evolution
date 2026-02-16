#!/bin/bash
# check-openclaw-update.sh - Checks for new versions of the OpenClaw package.

echo "📦 Checking for OpenClaw software updates via npm..."
echo ""

# 'npm outdated -g' checks all global packages. We grep for 'openclaw' to be specific.
# This will show the current, wanted, and latest versions if an update is available.
npm outdated -g | grep "openclaw" || echo "OpenClaw is up to date."
