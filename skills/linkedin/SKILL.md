# Skill: LinkedIn

Publish content and retrieve analytics from LinkedIn via the LinkedIn API.

## Authentication

```
LINKEDIN_ACCESS_TOKEN    OAuth2 access token (3-legged, expires in 60 days — refresh regularly)
LINKEDIN_PERSON_URN      urn:li:person:<id>  (for personal posts)
LINKEDIN_ORG_URN         urn:li:organization:<id>  (for company page posts)
```

## Key Operations

### Post a text/image update (UGC Post)
```bash
curl -s -X POST "https://api.linkedin.com/v2/ugcPosts" \
  -H "Authorization: Bearer $LINKEDIN_ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -H "X-Restli-Protocol-Version: 2.0.0" \
  -d '{
    "author": "'"$LINKEDIN_ORG_URN"'",
    "lifecycleState": "PUBLISHED",
    "specificContent": {
      "com.linkedin.ugc.ShareContent": {
        "shareCommentary": { "text": "Post text here" },
        "shareMediaCategory": "NONE"
      }
    },
    "visibility": { "com.linkedin.ugc.MemberNetworkVisibility": "PUBLIC" }
  }'
```

### Upload image (register → upload → reference in post)

**Step 1 — register upload:**
```bash
curl -s -X POST "https://api.linkedin.com/v2/assets?action=registerUpload" \
  -H "Authorization: Bearer $LINKEDIN_ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "registerUploadRequest": {
      "recipes": ["urn:li:digitalmediaRecipe:feedshare-image"],
      "owner": "'"$LINKEDIN_ORG_URN"'",
      "serviceRelationships": [{"relationshipType":"OWNER","identifier":"urn:li:userGeneratedContent"}]
    }
  }'
# Returns: uploadUrl and asset URN
```

**Step 2 — upload binary:**
```bash
curl -s -X PUT "<uploadUrl>" \
  -H "Authorization: Bearer $LINKEDIN_ACCESS_TOKEN" \
  --upload-file image.jpg
```

**Step 3** — use asset URN in the UGC post body under `media`.

### Get organisation follower count
```bash
curl "https://api.linkedin.com/v2/organizationalEntityFollowerStatistics?q=organizationalEntity&organizationalEntity=<org_urn>" \
  -H "Authorization: Bearer $LINKEDIN_ACCESS_TOKEN"
```

## Notes
- Access tokens expire in 60 days; refresh flow requires offline_access scope
- Company page posts require `r_organization_social` and `w_organization_social` scopes
