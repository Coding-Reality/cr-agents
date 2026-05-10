# Skill: Redmine

Redmine is the team's project and issue tracking system.

## Authentication

```
REDMINE_URL        Base URL, e.g. https://redmine.intra.coding-reality.com
REDMINE_API_KEY    User API key (from My Account → API access key)
```

## Key Operations

### List projects
```bash
curl -H "X-Redmine-API-Key: $REDMINE_API_KEY" \
  "$REDMINE_URL/projects.json?limit=100"
```

### List issues
```bash
curl -H "X-Redmine-API-Key: $REDMINE_API_KEY" \
  "$REDMINE_URL/issues.json?project_id=<id>&status_id=open&limit=50"
```

### Create issue
```bash
curl -s -X POST "$REDMINE_URL/issues.json" \
  -H "X-Redmine-API-Key: $REDMINE_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "issue": {
      "project_id": <project_id>,
      "subject": "Issue title",
      "description": "Details",
      "tracker_id": 1,
      "priority_id": 2
    }
  }'
```

### Update issue
```bash
curl -s -X PUT "$REDMINE_URL/issues/<id>.json" \
  -H "X-Redmine-API-Key: $REDMINE_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"issue": {"status_id": 3, "notes": "Update note"}}'
```

### Common status IDs
| ID | Status |
|----|--------|
| 1  | New    |
| 2  | In Progress |
| 3  | Resolved |
| 5  | Closed |

## Notes
- Tracker IDs vary by instance — query `/trackers.json` to list them
- Priority IDs: 1=Low, 2=Normal, 3=High, 4=Urgent, 5=Immediate
