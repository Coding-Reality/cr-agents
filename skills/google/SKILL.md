# Skill: Google (ClawHub)

Access Google Workspace services via the ClawHub Google skill pack.

## Installation

This skill is installed via ClawHub. Declare in `values.yaml`:
```yaml
skills:
  - name: "@clawhub/skill-google"
    version: "latest"
```

## Authentication

```
GOOGLE_SERVICE_ACCOUNT_JSON    JSON key for a Google Service Account (base64 or file path)
GOOGLE_WORKSPACE_DOMAIN        e.g. coding-reality.com  (for Workspace-scoped operations)
```

Or for user-delegated access:
```
GOOGLE_OAUTH_CLIENT_ID
GOOGLE_OAUTH_CLIENT_SECRET
GOOGLE_OAUTH_REFRESH_TOKEN
```

## Available Capabilities (via ClawHub skill)

### Gmail
- Send email on behalf of a user or shared inbox
- Search inbox by query string (same syntax as Gmail search)
- Read, label, and archive messages

### Google Calendar
- Create, update, cancel events
- Check availability / free-busy for a user or room
- List upcoming events for a calendar

### Google Drive
- Upload, download, and share files
- Create and update Google Docs/Sheets
- Search Drive by name or content

### Google Search Console
- Query search performance: clicks, impressions, CTR, position by page and query
- Compare date ranges

### Google Sheets
- Read and write cell ranges
- Append rows to a sheet (useful for logging/reporting pipelines)

## Notes
- Service Account must be granted domain-wide delegation for Workspace operations
- Scopes required vary by operation — request only what's needed
- For Search Console, the service account must be added as a verified owner/user in GSC
