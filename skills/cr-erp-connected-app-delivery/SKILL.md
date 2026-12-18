---
name: cr-erp-connected-app-delivery
description: Map a Coding Reality customer project to ERPNext, a Frappe bench and custom apps, then deploy and verify a fullscreen CR DP app through Frappe Application Connections. Use for project discovery, staging and authorized releases.
---

# Deliver an ERP project through Application Connections

## Match the engagement and requirements

Use Andrew orchestration, CR work intake and ERPNext operations. On CR ERP, match the Customer or payer, beneficiary, Project, existing delivery Task and signed project scope. Read the actual statement of work and acceptance criteria. Link commercial review separately from engineering delivery. Reuse an existing delivery Task or create a missing one under the verified project using the match-first policy. Keep operational data on the customer site.

Map each requirement to a workflow, actor, source DocType, permitted actions and acceptance check. Verify the deployed versions and roles. Prefer standard ERPNext where it meets the requirement, site configuration for bounded changes, and a versioned Frappe app for business rules, migrations and scoped APIs. Use CR DP for the fullscreen experience. Keep stock, accounting and customer state in ERPNext. Record unsupported requirements and the specific engineering work they need.

## Select and qualify the bench

Resolve the canonical hostname, internal site name, bench, runtime owner, app list, environment, source revisions and current serving health. Bench code can be shared across sites while installation and migrations are site-specific. Inspect every site on the bench before changing shared code. Follow the owning Pilot or immutable-image runbook, as applicable. Preserve a staging backup and previous pins. Install the pinned custom apps using the owning release procedure, migrate the named site, build and serve assets, and read back installed versions and schema. Verify isolation, staged mail settings and the expected role permissions.

## Deploy and connect

Read the current CR DP deployment skill and platform README. Read the pinned Frappe apps repository's `apps/cr_dp_gateway/README.md` and the platform's existing Application Connections Worker example. Use the approved runner or a small supported build, inspect artifacts, commit source, and deploy to the exact staging environment with scoped credentials. Record the immutable deployment ID and its HTTPS origin.

Use one native CR DP Installation per deployed project on the target Frappe site. Set the exact organisation, project, environment, deployment, origin, allowed role and declared pages. Save disabled, provision the binding once, and install the one-time token in the Worker's server-side secret configuration. Use the public JWK and exact binding metadata to verify the short-lived launch proof according to the installed gateway contract. Allow framing only by the canonical Frappe origin. Remove the launch fragment immediately and keep the proof in memory. Keep credentials, cookies and proof material out of URLs, logs and build artifacts. Enable the installation after both ends are configured.

The gateway connection operation confirms a live identity and role and returns connection metadata. For business reads or writes, implement or reuse narrow Frappe APIs with their own verified per-user and per-document permissions. Use native controller actions and validation for transactional writes. Keep demo records in isolated staging and render explicit empty or error states when live data is unavailable.

## Verify through the normal entry point

Launch the project card from Frappe Desk as an allowed staging user. Verify fullscreen presentation, declared pages, Worker asset/API routing and actual stock, client and invoicing outcomes against each agreed check. Test a denied user, expiry and revocation, and confirm the Worker serves the intended immutable deployment. Record build and deployment evidence, site/app versions, connection ID, checks passed, and outstanding acceptance gaps on the delivery Task. A healthy ping or successful launch verifies only that layer. For rollback, disable the connection and use the owning site and platform release procedures.
