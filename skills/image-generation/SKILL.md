# Skill: Image Generation

Generate images using AI image generation models via the OpenAI-compatible API.

## Authentication

Uses the same `OPENAI_API_KEY` and `OPENAI_BASE_URL` already configured in the instance.
If the base URL provider doesn't support image generation, a dedicated key may be set:

```
IMAGE_GEN_API_KEY      Optional override (defaults to OPENAI_API_KEY)
IMAGE_GEN_BASE_URL     Optional override (defaults to OPENAI_BASE_URL)
IMAGE_GEN_MODEL        Model to use, e.g. dall-e-3, flux-dev, stable-diffusion
```

## Key Operations

### Generate image (OpenAI-compatible)
```bash
curl -s -X POST "$IMAGE_GEN_BASE_URL/images/generations" \
  -H "Authorization: Bearer $IMAGE_GEN_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "'"${IMAGE_GEN_MODEL:-dall-e-3}"'",
    "prompt": "Professional team photo style, light background, tech startup aesthetic",
    "n": 1,
    "size": "1024x1024",
    "quality": "standard",
    "response_format": "url"
  }'
# Returns: { "data": [{ "url": "<image_url>", "revised_prompt": "..." }] }
```

### Download generated image
```bash
curl -sL "<image_url>" -o output.png
```

## Prompt Guidelines

For brand-consistent images:
1. **Style**: "professional, clean, minimal, light background" for LinkedIn/corporate
2. **Social**: "vibrant, bold colours, modern design" for Instagram/Facebook
3. **Avoid**: faces (unreliable), text in image (distorts), copyrighted styles
4. Always include: subject, mood, colour palette, format/ratio hint

## Output

Generated images are temporary URLs (expire in ~60 minutes for OpenAI).
Download immediately and store to a persistent location before using in posts.

## Notes
- Dall-E 3 available sizes: 1024x1024, 1792x1024, 1024x1792
- Always review generated images before attaching to customer-facing posts
- Log the prompt and revised_prompt for reproducibility
