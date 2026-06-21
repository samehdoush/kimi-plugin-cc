#!/bin/bash
set -euo pipefail

# Kimi Delegate Helper Script
# Usage: kimi-delegate.sh "<user request>"

if [ $# -eq 0 ]; then
  echo "Usage: kimi-delegate.sh \"<user request>\""
  exit 1
fi

USER_REQUEST="$*"

if ! command -v kimi >/dev/null 2>&1; then
  echo "Error: kimi CLI not found. Install it from https://kimi.com/code/docs"
  exit 1
fi

kimi -p "You are Kimi, an expert software engineer working in $(pwd). The user asked: ${USER_REQUEST}. Please implement the requested changes, run relevant tests if they exist, and report what you changed. Avoid destructive operations (rm -rf, git reset --hard, database drops, etc.) unless explicitly requested."
