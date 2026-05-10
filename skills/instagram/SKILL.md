# Skill: Instagram

Publish and monitor content on Instagram via the Instagram Graph API.

## Authentication

```
INSTAGRAM_ACCESS_TOKEN    Long-lived User Access Token (via Meta Developer console)
INSTAGRAM_BUSINESS_ID     Instagram Business Account ID
```

Tokens expire — refresh before expiry using the token refresh endpoint:
```bash
curl "https://graph.instagram.com/refresh_access_token?grant_type=ig_refresh_token&access_token=$INSTAGRAM_ACCESS_TOKEN"
```

## Key Operations

### Upload image post (2-step: create container → publish)

**Step 1 — create media container:**
```bash
curl -s -X POST "https://graph.facebook.com/v19.0/$INSTAGRAM_BUSINESS_ID/media" \
  -d "image_url=<publicly_accessible_image_url>" \
  -d "caption=Caption text with #hashtags" \
  -d "access_token=$INSTAGRAM_ACCESS_TOKEN"
# Returns: { "id": "<container_id>" }
```

**Step 2 — publish container:**
```bash
curl -s -X POST "https://graph.facebook.com/v19.0/$INSTAGRAM_BUSINESS_ID/media_publish" \
  -d "creation_id=<container_id>" \
  -d "access_token=$INSTAGRAM_ACCESS_TOKEN"
```

### Get recent media insights
```bash
curl "https://graph.facebook.com/v19.0/$INSTAGRAM_BUSINESS_ID/media?fields=id,caption,media_type,timestamp,like_count,comments_count&access_token=$INSTAGRAM_ACCESS_TOKEN"
```

### Get post insights
```bash
curl "https://graph.facebook.com/v19.0/<media_id>/insights?metric=reach,impressions,engagement&access_token=$INSTAGRAM_ACCESS_TOKEN"
```

## Notes
- Images must be publicly accessible URLs at post time (use a temporary CDN or S3 pre-signed URL)
- Reels and Stories require different container parameters — check Meta docs for `media_type=REELS`
- Rate limits: 200 calls/hour per user token
