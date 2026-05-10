# Skill: Chatwoot

Chatwoot is the team's customer support and live chat platform.

## Authentication

```
CHATWOOT_URL          Base URL, e.g. https://support.intra.coding-reality.com
CHATWOOT_API_KEY      User access token (Profile Settings → Access Token)
CHATWOOT_ACCOUNT_ID   Numeric account ID (from URL: /app/accounts/<id>)
```

## Key Operations

Base path: `$CHATWOOT_URL/api/v1/accounts/$CHATWOOT_ACCOUNT_ID`

### List open conversations
```bash
curl -H "api_access_token: $CHATWOOT_API_KEY" \
  "$CHATWOOT_URL/api/v1/accounts/$CHATWOOT_ACCOUNT_ID/conversations?status=open"
```

### Get conversation
```bash
curl -H "api_access_token: $CHATWOOT_API_KEY" \
  "$CHATWOOT_URL/api/v1/accounts/$CHATWOOT_ACCOUNT_ID/conversations/<id>"
```

### Send reply
```bash
curl -s -X POST \
  "$CHATWOOT_URL/api/v1/accounts/$CHATWOOT_ACCOUNT_ID/conversations/<id>/messages" \
  -H "api_access_token: $CHATWOOT_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"content": "Reply text here", "message_type": "outgoing", "private": false}'
```

### Assign conversation
```bash
curl -s -X PATCH \
  "$CHATWOOT_URL/api/v1/accounts/$CHATWOOT_ACCOUNT_ID/conversations/<id>/assignments" \
  -H "api_access_token: $CHATWOOT_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"assignee_id": <agent_id>}'
```

### Resolve conversation
```bash
curl -s -X PATCH \
  "$CHATWOOT_URL/api/v1/accounts/$CHATWOOT_ACCOUNT_ID/conversations/<id>/toggle_status" \
  -H "api_access_token: $CHATWOOT_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"status": "resolved"}'
```

## Notes
- `private: true` in messages sends internal notes (not visible to customer)
- Inbox IDs vary by instance — list with `/api/v1/accounts/<id>/inboxes`
