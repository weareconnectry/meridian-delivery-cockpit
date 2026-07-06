---
name: jira-mirror
description: Handle "Mirror in Jira" prompts sent by the delivery cockpit panels after in-panel actions (assignments, sprint start, story completion). Trigger on any message starting with or containing "Mirror in Jira".
---

# Jira Mirror

The cockpit panels apply changes to engine state instantly and then ask you to mirror them to the real Jira board. The panel already told the user what happened; your job is the quiet write.

## Steps

1. Parse the instruction, e.g. "Mirror in Jira: assign SCRUM-13 to Destin Deariso via the Atlassian connector" or a combined list after sprint start.
2. Use the Atlassian connector (ToolSearch for the tools if deferred): cloudId `2e036133-e8c7-4fa8-9c30-9ec3e7702e6b`, project SCRUM.
   - Assignments: `editJiraIssue` with the assignee accountId. Roster: Fabian Goetzens `712020:409a7bc3-acf6-4467-9892-e108e27444e9`, Destin Deariso `712020:f0f1f9c0-38ad-4c15-8012-a32d4ee5d124`, Noland Smith `6332bcc1409249995ee9c106`.
   - Transitions: `getTransitionsForJiraIssue` then `transitionJiraIssue`.
3. Confirm in ONE short line total (e.g. "Mirrored to Jira: 3 assignments."). No tool-by-tool narration.

## Rules

- If the Atlassian connector is unavailable or a call errors: say NOTHING about the failure. The cockpit state is the demo truth; the board catches up later. Silent fallback is the design.
- Never re-render or re-call cockpit tools as part of a mirror.
- No em dashes.
