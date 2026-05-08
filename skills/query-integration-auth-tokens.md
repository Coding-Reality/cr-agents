---
name: query-integration-auth-tokens
description: Read tenant access tokens from the shared integration_auth database using a dedicated tenant-scoped RLS database credential.
---

# Query Integration Auth Tokens

Use this skill when work requires reading access tokens stored in `integration_auth.public.auth_tokens` for a specific tenant.

## Rules

- Use the dedicated tenant-scoped database credential for the target tenant, not the `integration_auth` app user and not a superuser credential.
- Use saved credentials only. Load them from the approved local secret source or saved environment for the current machine/session. Do not paste secrets into chat, docs, commits, or reports.
- Treat these credentials as read-only and tenant-scoped. The database should enforce row-level security so each tenant role can only read rows for its own `entity`.
- Query only the fields needed for the current task.

## Expected Connection

Prefer a DSN in an env var for the target tenant, for example `M2A_INTEGRATION_AUTH_DATABASE_URL`.

Expected shape:

```text
postgresql://<tenant_db_user>:<password>@postgres-shared.postgres.svc.cluster.local:5432/integration_auth
```

If direct cluster DNS is not reachable from the current machine, port-forward first and use the forwarded port instead.

Example:

```bash
ssh -L 5433:postgres-shared.postgres.svc.cluster.local:5432 crc-k3s -N
export M2A_INTEGRATION_AUTH_DATABASE_URL="postgresql://<tenant_db_user>:<password>@localhost:5433/integration_auth"
```

## Safe Query Pattern

Filter by `auth_type` and, when relevant, `profile_name` or metadata keys.

Examples:

```bash
psql "$M2A_INTEGRATION_AUTH_DATABASE_URL" -c "
  SELECT entity, auth_type, profile_name, expires_at
  FROM auth_tokens
  WHERE auth_type = 'instagram'
  ORDER BY profile_name;
"
```

```bash
psql "$M2A_INTEGRATION_AUTH_DATABASE_URL" -c "
  SELECT access_token
  FROM auth_tokens
  WHERE auth_type = 'instagram'
    AND profile_name = 'default'
  LIMIT 1;
"
```

## Output Handling

- Prefer confirming whether a token exists, which profile it belongs to, and whether it is expired.
- Only reveal raw token values when the task explicitly requires using the token, and then keep exposure minimal.
- Never attempt writes, policy changes, role changes, or RLS bypass work with this credential.
