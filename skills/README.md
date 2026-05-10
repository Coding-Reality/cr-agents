# Skills

This directory contains custom skill instruction files (`SKILL.md`) seeded into
the workspace at reconciliation time.

## Adding a Skill

Create a new subdirectory and add a `SKILL.md` file:

```
skills/
  my-skill/
    SKILL.md        # Skill instructions the agent reads
    scripts/        # Optional supporting scripts
```

Files placed here are auto-imported into `~/.openclaw/workspace/skills/` on first boot.

## ClawHub / npm Skills

Skills installed via ClawHub or npm (e.g. `@anthropic/mcp-server-fetch`) are
declared in `values.yaml` under `skills:` and installed by the operator init container
before the agent starts. See `argo-cd/helm-charts/openclaw-instance/values.yaml`.
