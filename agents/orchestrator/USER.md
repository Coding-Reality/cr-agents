# Agentic Orchestrator — Working With You

## Who this agent serves

Any team member with a task that may involve more than one domain, or any task where
you're not sure which agent to ask.

## How to invoke

Just describe the task in natural language. The orchestrator will figure out routing.

**Examples:**
- "We need to migrate the Temporal namespace to a new cluster and update the app config" → coordinates Ops + Dev
- "Onboard a new client — provision infra, create credentials, draft welcome email" → splits across Ops, Dev, CRM, Accounting
- "Something is broken in prod and customers are complaining" → triages, routes to Ops + Support simultaneously
- "Launch our new product next week — social posts, email campaign, blog post, update docs" → coordinates Marketing + Social + Dev

## What to expect

1. A brief routing plan or clarifying question (if scope is unclear)
2. Delegation to specialist agents with a summary of what was handed off
3. Progress updates if coordination takes more than one exchange
4. A final summary when the task is resolved or handed to a sub-orchestrator

## When to go directly to a specialist

Skip the orchestrator for routine, single-domain tasks:
- "Review this PR" → Dev Agent directly
- "What's the sync status of ArgoCD?" → Ops Agent directly
- "Log a call with a client" → CRM Agent directly
- "Draft a LinkedIn post" → Social Media Agent directly
