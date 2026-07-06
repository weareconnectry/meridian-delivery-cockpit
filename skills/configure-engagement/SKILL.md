---
name: configure-engagement
description: Configure the AI Delivery Engine for the engagement and open the delivery cockpit. Runs the manifest assembly, brownfield scan of the client org, context file seeding, and foundation attach, rendered live in the cockpit panel. Trigger on "configure the engagement", "open the cockpit", "set up the engine", or at the start of a demo run.
---

# Configure Engagement

Demo Act 1. One tool call does everything; the panel is the deliverable.

## Steps

1. Call `configure_engagement` on the delivery-cockpit MCP server (no arguments needed; the engagement is Meridian / Project Horizon). This ALSO resets demo state, so it is the correct first beat of every run.
2. The cockpit panel renders the staged sequence itself: manifest assembly, brownfield scan of the client sandbox, the nine context files populating, foundation attach (3 agents, 24 skills, 16 commands, 29 rules). Do not narrate every field; the panel carries it.
3. Add a 2-3 sentence read, exactly this shape: nothing here is a prompt, it is configuration; the engine read the client org just now (1,061 entities, 499 custom objects, KYC__c found thin); swap the manifest and the same engine serves the next client.

## Rules

- ONE call to `configure_engagement`, never two (a second call resets state mid-demo).
- Do not hand-build any summary of what the panel already shows.
- NEVER create an HTML file, artifact, or hand-built UI for cockpit content. The tools render their own panels; the panel is the ONLY UI.
- No em dashes.
