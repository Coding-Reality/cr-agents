# Skill: Facebook

Publish content and retrieve page insights via the Facebook Graph API.

## Authentication

```
FACEBOOK_PAGE_ACCESS_TOKEN    Page Access Token (never-expiring if generated from long-lived user token)
FACEBOOK_PAGE_ID              Numeric Facebook Page ID
```

## Key Operations

### Post text update
```bash
curl -s -X POST "https://graph.facebook.com/v19.0/$FACEBOOK_PAGE_ID/feed" \
  -d "message=Post text here" \
  -d "access_token=$FACEBOOK_PAGE_ACCESS_TOKEN"
```

### Post with image
```bash
# Step 1 — upload photo
curl -s -X POST "https://graph.facebook.com/v19.0/$FACEBOOK_PAGE_ID/photos" \
  -d "url=<publicly_accessible_image_url>" \
  -d "published=false" \
  -d "access_token=$FACEBOOK_PAGE_ACCESS_TOKEN"
# Returns: { "id": "<photo_id>" }

# Step 2 — create post referencing photo
curl -s -X POST "https://graph.facebook.com/v19.0/$FACEBOOK_PAGE_ID/feed" \
  -d "message=Caption here" \
  -d 'attached_media=[{"media_fbid":"<photo_id>"}]' \
  -d "access_token=$FACEBOOK_PAGE_ACCESS_TOKEN"
```

### Schedule a post
```bash
curl -s -X POST "https://graph.facebook.com/v19.0/$FACEBOOK_PAGE_ID/feed" \
  -d "message=Scheduled post" \
  -d "published=false" \
  -d "scheduled_publish_time=<unix_timestamp>" \
  -d "access_token=$FACEBOOK_PAGE_ACCESS_TOKEN"
```

### Get page insights
```bash
curl "https://graph.facebook.com/v19.0/$FACEBOOK_PAGE_ID/insights?metric=page_impressions,page_engaged_users,page_fans&period=day&access_token=$FACEBOOK_PAGE_ACCESS_TOKEN"
```

## Notes
- Page Access Tokens are distinct from User Access Tokens — always use the Page token for page actions
- `scheduled_publish_time` must be at least 10 minutes and at most 30 days in the future
