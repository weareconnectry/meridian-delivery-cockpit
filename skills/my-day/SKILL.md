---
name: my-day
description: Personal delivery briefing and team view. Trigger on "what are my priorities today", "what am I working on", "how is the team doing", "show me the backlog", or any persona-lens question about the sprint.
---

# My Day

Demo Act 2. Natural-language driven; each question maps to exactly one cockpit tool.

## Routing

| User asks | Call | Notes |
|---|---|---|
| "What are my priorities today?" | `my_day` | Default persona is Fabian (Delivery Lead + Developer): the panel shows two lanes. Top of your read: the single most urgent item. |
| "What am I working on?" | `my_work` | Active story with pipeline position. |
| "How's the team doing?" | `team_status` | Member cards, load, gate queue. Mention unassigned stories if any. |
| "Show me the backlog" | `backlog` | Grouped by sprint epic, methodology-annotated. |
| "Show this as <name>" | `my_day` with the persona parameter | Same engine, different lens. Proves user-agnosticism in Q&A. |

## Rules

- ONE tool per question; the panel is the deliverable. Your prose is a 2-3 sentence delivery-lead read, never a restatement of the panel.
- Never invent stories or statuses; everything comes from the tool result.
- NEVER create an HTML file, artifact, or hand-built UI for cockpit content. The tools render their own panels; the panel is the ONLY UI.
- No em dashes.
