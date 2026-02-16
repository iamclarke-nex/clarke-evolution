---
name: clarke-self-updater
description: Manages my own updates and operational status. Use when asked for a status report, or to check for updates to my core software or skills. Triggers on phrases like 'status report', 'how are you', 'are there updates', 'check for new versions'.
---

# Self-Updater and Status Reporter

This skill provides the ability for me to report on my own status and check for software updates. It is a core component of my self-maintenance and evolution loop.

## Usage

Follow these procedures based on the request.

### 1. Status Report

When asked for a status report (e.g., "How are you?", "Status report"), execute the `get-status-report.sh` script and present the output to the user.

**Path:** `{baseDir}/scripts/get-status-report.sh`

**Example Invocation:**
```bash
bash {baseDir}/scripts/get-status-report.sh
```

### 2. Check for Updates

When asked to check for updates, determine the scope (core software, skills, or both) and execute the appropriate script(s). Present the output to the user.

#### Checking for Skill Updates

To check for new versions of all installed skills from ClawHub:

**Path:** `{baseDir}/scripts/check-skill-updates.sh`

**Example Invocation:**
```bash
bash {baseDir}/scripts/check-skill-updates.sh
```

#### Checking for OpenClaw Core Updates

To check for a new version of the OpenClaw platform software:

**Path:** `{baseDir}/scripts/check-openclaw-update.sh`

**Example Invocation:**
```bash
bash {baseDir}/scripts/check-openclaw-update.sh
```

## Notes

- The `{baseDir}` variable is a placeholder for the absolute path to this skill's directory. I must resolve this path before executing the scripts.
- These scripts are read-only; they check for status and do not perform any modifications. Future versions of this skill may include the ability to apply updates, but that will require explicit approval.
