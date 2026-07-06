# AI Delivery Engine (Cowork plugin)

The Salesforce delivery methodology of the AI Delivery Engine, served centrally via MCP with a live delivery cockpit. Companion to the sf-delivery-engine repository: the same foundation (agents, skills, commands, rules), iteration two, one operating model per engagement instead of one repo clone per team.

## Install

In Claude Code / Cowork:

```
/plugin marketplace add weareconnectry/meridian-delivery-cockpit
/plugin install meridian-delivery-cockpit@meridian-delivery-cockpit
```

The plugin auto-connects the delivery-cockpit MCP server and registers four agents (delivery-lead, architect, developer, qa) plus six skills (/configure-engagement, /onboarding, /refinement, /my-day, /work-story, /jira-mirror).

## What it is

- One MCP server, one cockpit panel: Engagement Setup, My Day, Team and Backlog, Story Execution, Flywheel
- Manifest-driven configuration (the engine's manifest.json schema)
- Ticket-gated story execution through quality gates
- Evidence written to the systems of record: Jira transition and a client-org acceptance record
- Lessons captured and promoted into the foundation catalog
