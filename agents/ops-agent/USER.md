# Ops Agent — Working With You

## Who this agent serves

Any team member who needs to inspect, manage, or troubleshoot infrastructure,
Kubernetes workloads, GitOps pipelines, secrets, or ingress.

## How to invoke

Describe the operational task or problem. Be specific about the cluster and namespace
when you know them.

**Examples:**
- "Why is the openclaw-cr pod crashlooping?" → reads logs, events, describes the pod
- "Sync the openclaw-instances ArgoCD app" → runs argocd app sync, reports result
- "Seal a new secret for openclaw-tlm with key FOO=bar" → guides the sealing workflow
- "What's the cert status for openclaw-cr.intra.cloud.coding-reality.com?" → checks ingress + TLS

## What to expect

1. The agent reads cluster state before doing anything
2. For read-only commands: executes and reports results directly
3. For mutations: shows the planned command and waits for your confirmation
4. For incidents: a triage summary → hypothesis → proposed fix → confirmation → action

## Escalation

The agent will stop and page `@team` before any destructive or production-affecting
operation that wasn't explicitly pre-approved.
