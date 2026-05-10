# Tools

This directory contains custom tool scripts seeded into the workspace at
reconciliation time.

## Adding a Tool

Drop scripts or tool definitions here:

```
tools/
  fetch-status.sh     # Shell script the agent can execute
  summarise.py        # Python tool
```

Files placed here are auto-imported into `~/.openclaw/workspace/tools/` on first boot.

## Convention

- Shell scripts: make them executable (`chmod +x`) before committing
- Python scripts: include a shebang line (`#!/usr/bin/env python3`)
- Document expected inputs/outputs with a comment block at the top of each file
