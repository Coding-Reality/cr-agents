#!/usr/bin/env bash
# env-credentials.sh — list available credential env vars for this agent instance
#
# All credentials are injected from two Kubernetes Secrets:
#   openclaw-secrets        — Mattermost bot token
#   openclaw-tenant-secrets — per-entity credentials (API keys, tokens, etc.)
#
# They are available as environment variables in this shell and in any
# subprocess or tool you run.
#
# Usage: source this file or call it to see what credentials are present.

echo "=== Available credentials ==="
echo ""

# List env vars that look like credentials (keys, tokens, passwords, URLs with auth)
env | grep -E '^(.*_KEY|.*_TOKEN|.*_SECRET|.*_PASSWORD|.*_DSN|.*_URL|GITHUB_|ANTHROPIC_|OPENAI_|.*_API)' \
    | sed 's/=.*/=<redacted>/' \
    | sort

echo ""
echo "Reference them in scripts as: \${VAR_NAME}"
echo "Reference them in config as:  \"\${VAR_NAME}\""
