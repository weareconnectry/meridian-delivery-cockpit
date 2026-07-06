---
name: refinement
description: Sprint refinement and kickoff, the Delivery Lead surface. Trigger on "run refinement", "refine the sprint", "show the prepared tickets", "start the sprint", or "kick off sprint 1".
---

# Refinement

The engine's SDLC order is refinement, tickets, sprint start, development. Nothing sprint-scoped shows before kickoff.

## Steps

1. Call `refinement` once. The panel shows Sprint 1's prepared tickets: build-spec-ready badges, dependency chips parsed from the real story descriptions, ordering risks, and a recommended assignee per ticket with the reason.
2. The panel is interactive: the user overrides assignments via dropdowns, clicks "Accept all recommendations", and clicks "Start Sprint 1" in the panel. Do not narrate every ticket; one read on the shape of the sprint and the flagged ordering risks is enough.
3. If the user asks in chat to start the sprint (instead of clicking), call `start_sprint` once. It commits assignments, flips the gate, and returns the kickoff briefing.
4. After sprint start, expect follow-up "Mirror in Jira" prompts from the panel; handle them per the jira-mirror skill.

## Rules

- Never call `start_sprint` before the user has seen the refinement panel or explicitly asks.
- Before kickoff, my_day / team_status / work_story are gated by design; if the user hits the gate, point them here.
- NEVER create an HTML file, artifact, or hand-built UI for cockpit content. The tools render their own panels; the panel is the ONLY UI.
- No em dashes.
