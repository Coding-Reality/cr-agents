---
name: twenty-crm
description: Twenty CRM is the team's open-source CRM for managing contacts, companies, and deals.
version: 1.0.0
---

# Skill: Twenty CRM

Twenty CRM is the team's open-source CRM for managing contacts, companies, and deals.

## Authentication

```
TWENTY_CRM_URL        Base URL, e.g. https://crm.intra.coding-reality.com
TWENTY_CRM_API_KEY    API key from Settings → API & Webhooks
```

## Key Operations

Twenty CRM uses a GraphQL API at `$TWENTY_CRM_URL/api`.

### Search contacts
```bash
curl -s -X POST "$TWENTY_CRM_URL/api" \
  -H "Authorization: Bearer $TWENTY_CRM_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"query": "{ people(filter: {name: {like: "%Smith%"}}) { edges { node { id name { firstName lastName } emails { primaryEmail } } } } }"}'
```

### Create contact
```bash
curl -s -X POST "$TWENTY_CRM_URL/api" \
  -H "Authorization: Bearer $TWENTY_CRM_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"query": "mutation { createPerson(data: { name: { firstName: "Jane", lastName: "Smith" }, emails: { primaryEmail: "jane@example.com" } }) { id } }"}'
```

### Create company
```bash
curl -s -X POST "$TWENTY_CRM_URL/api" \
  -H "Authorization: Bearer $TWENTY_CRM_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"query": "mutation { createCompany(data: { name: "Acme Ltd", domainName: { primaryLinkUrl: "acme.com" } }) { id } }"}'
```

### Log a note / activity
```bash
curl -s -X POST "$TWENTY_CRM_URL/api" \
  -H "Authorization: Bearer $TWENTY_CRM_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"query": "mutation { createNote(data: { title: "Call", body: "Discussed enterprise plan", noteTargets: { createMany: { data: [{ personId: "<person-id>" }] } } }) { id } }"}'
```

## Notes
- Use the Twenty CRM web UI to discover field names and custom object schemas
- All IDs are UUIDs — store them when creating records to avoid duplicate lookups
- The GraphQL schema can be introspected at `$TWENTY_CRM_URL/api` with a standard introspection query
