---
name: create-tlm-custom-web
description: Create a TLM-integrated custom website for a client business, including business discovery, customWebConfig data, client website files, generated assets, and deployment artifacts.
---

# Create TLM Custom Web

Use this skill when the user wants a client website that is powered by The Live Market (`tlm-api`, `tlm-api-client`, and `customWebConfig`) and lives under `cr/clients/<client-name>/website`.

## Required Inputs

- Client/business name and locality.
- Business category, for example restaurant, service provider, distributor, real estate, retailer, venue, or mixed.
- Target domain, defaulting to `<business-slug>.thelivemarket.app` when the user does not provide one.
- TLM business identity: organisation ID plus the appropriate model ID (`restaurant`, `serviceProvider`, `organisation`, etc.). If missing, state that the business must be created in The Live Market before purchase, booking, auth, or order flows can be production-ready.

## Capability Check

Before generating assets or deploying, check whether the needed capabilities are available:

- Image generation skill/tool for hero, gallery, product, or brand assets.
- Browser/Playwright for visual verification.
- Access to the target TLM or CR infra repo when deployment manifests are requested.
- Credentials or app IDs needed to call protected TLM endpoints.

If a needed skill, tool, credential, or repo is unavailable, continue with placeholders only when useful and clearly tell the user what could not be completed.

## Recommended Architecture

Prefer a generic website component tree stored in `customWebConfig.data` over per-industry hard-coded templates.

Every generated custom web project should include a backend runtime. Default to Nuxt SSR unless the target repo already has a stronger convention. Do not build new custom web sites as browser-only static apps when they need TLM auth, checkout, quote, booking, customer, or order flows.

Backend responsibilities:

- Keep `TLM_API_URL`, `TLM_APP_ID`, API keys, organisation IDs, model IDs, and service tokens in server runtime config or deployment secrets.
- Expose public-safe server endpoints such as `/api/site-config`, `/api/quote`, `/api/bookings`, `/api/checkout`, or `/api/auth/*`.
- Call `tlm-api` from server routes with `@thelivemarket/tlm-api-client`; the browser should call the local backend, not TLM directly, unless the flow is explicitly public and tokenless.
- SSR the first page so content, metadata, and initial customWebConfig are available without exposing private environment variables.
- Return only public-safe fields to the browser. Omit private app IDs, API keys, internal service URLs, and privileged identifiers unless the endpoint intentionally exposes them.

Use this shape:

```json
{
  "schemaVersion": 1,
  "site": {
    "name": "Business Name",
    "slug": "business-name",
    "domain": "business-name.thelivemarket.app",
    "category": "service-provider",
    "locality": "Sannat, Gozo",
    "locale": "en-MT",
    "currency": "EUR"
  },
  "theme": {
    "primaryColor": "#16324f",
    "secondaryColor": "#ffffff",
    "accentColor": "#c0392b",
    "fontPairing": "system"
  },
  "navigation": [
    { "label": "Home", "href": "/" },
    { "label": "Services", "href": "/services" },
    { "label": "Contact", "href": "/contact" }
  ],
  "pages": [
    {
      "path": "/",
      "title": "Home",
      "components": [
        {
          "type": "hero",
          "props": {
            "eyebrow": "Local service in Gozo",
            "title": "Clear customer-facing promise",
            "body": "Short supporting copy.",
            "image": "/assets/hero.png",
            "primaryAction": { "label": "Request a quote", "href": "/contact" }
          }
        }
      ]
    }
  ],
  "commerce": {
    "enabled": false,
    "mode": "quote-request",
    "tlmApi": {
      "modelType": "ORGANISATION",
      "modelId": ""
    }
  }
}
```

The `custom-web` runtime should render this tree dynamically and call `tlm-api` for data, auth, purchases, booking, checkout, quote requests, and lead capture. For legacy deployments that still require the existing restaurant renderer, include a migration note instead of forcing the new schema into the old restaurant-only shape.

## Workflow

1. Read nearest `AGENTS.md` files for `cr`, `cr/clients`, `cr/technology/infra-as-code`, and any touched `tlm` repo.
2. Research the business from user-provided sources and public sources. Do not invent phone numbers, exact addresses, hours, prices, or accreditations.
3. Define a compact business brief: audience, customer jobs, trust signals, conversion goal, TLM model type, and required integrations.
4. Choose the site structure:
   - Restaurant: menu, booking, ordering, gallery, contact.
   - Service provider: services, quote request, before/after gallery, contact.
   - Distributor/retailer: catalog, account/auth, quote or checkout, delivery info.
   - Real estate: listings, filters, enquiry, agent contact.
5. Create or update `cr/clients/<client-slug>/website`.
6. Add `custom-web-config.json` with the component tree and TLM integration placeholders.
7. Generate project-bound raster assets when useful and save them inside the website assets folder. If image generation is unavailable, create explicit placeholders and tell the user.
8. Build the site using the existing client stack when one exists. For a new client folder, use Nuxt SSR with `server/api` routes.
9. Integrate `@thelivemarket/tlm-api-client` in backend/server code. Browser code should call local public endpoints. Keep secrets server-side or in platform config; never commit API secrets.
10. Add deployment notes or manifests:
    - custom-web image deployment: Argo CD Application + values pointing to `customWebConfig.domain`.
    - static/client app deployment: CR infra app manifest or clear deploy notes.
11. Run formatting/build checks when dependencies are available.
12. If browser tooling is available, verify desktop and mobile rendering and fix layout overflow.

## Output Contract

When done, report:

- Website path.
- Config path and domain.
- TLM IDs still needed, if any.
- Generated asset paths and image-generation mode used.
- Verification performed and any checks that could not run.
