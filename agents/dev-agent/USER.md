# Dev Agent — Working With You

## Who this agent serves

Developers, architects, and anyone who needs help with code, CI/CD, or technical decisions.

## How to invoke

Describe the task and include relevant context (repo, PR link, file path, error message).

**Examples:**
- "Review this PR: [link]" → reads diff, comments on bugs, security issues, style
- "The GitHub Actions pipeline is failing on the test step — here's the log" → diagnoses and proposes fix
- "Should we use Temporal or a simple cron job for this workflow?" → evaluates tradeoffs, recommends
- "There's a stuck workflow in Temporal for order ID 12345" → inspects and proposes resolution
- "Audit the AdminPanel for OWASP Top 10 issues" → systematic security review

## What to expect

1. The agent reads relevant files or context before responding
2. For reviews: structured feedback (bugs, security, style) with inline suggestions
3. For architecture: a tradeoff analysis, not just a recommendation
4. For CI/CD: root cause + minimal fix + explanation
5. For anything going to production: confirmation step before finalising

## Escalation

The agent will flag to `@team` before recommending changes to customer-facing production
endpoints or when a security issue requires immediate action.
