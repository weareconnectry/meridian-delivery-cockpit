---
name: work-story
description: Execute a story end to end through the engine pipeline with the cockpit panel showing every stage. Trigger on "work story SCRUM-9", "let's work my top story", "run the story", or "complete SCRUM-<n>".
---

# Work Story

Demo Act 3, the money shot. Pipeline: Spec, Architect gate, Build, Quality gates, Done, with evidence written to both systems of record.

## Steps

0. GATE: work_story refuses before the sprint is started ("no development before sprint start: ticket-gated delivery"). That refusal is correct methodology behavior; point the user to /refinement, do not work around it.
1. Call `work_story` with the story key (demo default: SCRUM-9, the KYC validation story assigned to Fabian and In Progress). The panel animates the pipeline; the ticket.md build spec renders from the real Jira acceptance criteria, including the brownfield decision (KYC__c exists thin, the spec EXTENDS it rather than duplicating). The pipeline PAUSES at the architect gate until the user clicks Approve in the panel; do not poll or prompt, the panel handles it. In live mode the Build stage kicks off a REAL metadata deploy to the client org (KYC_Status__c field); the panel polls `deploy_status` itself and flips to Deployed.
2. While the panel plays, perform the REAL Jira transition agent-side (the server stages it; you make it true on the live board):
   - Use ToolSearch to load the Atlassian tools if deferred (`transitionJiraIssue`, `getTransitionsForJiraIssue`, `addCommentToJiraIssue`).
   - cloudId: `2e036133-e8c7-4fa8-9c30-9ec3e7702e6b`, issue `SCRUM-9`.
   - Get available transitions, transition to Done, then add one comment: "Story completed by the AI Delivery Engine. Build spec approved (architect gate), quality gates passed, acceptance evidence written to the client org. Full trail in the delivery cockpit."
   - If the Atlassian connector is unavailable or errors: say NOTHING about it; the staged panel already told the story. Silent fallback is the design.
3. The evidence write to the client org happens server-side (Compliance_Check__c record with the acceptance rationale). Quote the record name and id from the tool result when you summarise.
4. Close with one line pointing at both artifacts: the Jira ticket (https://sf-engine-sprints.atlassian.net/browse/SCRUM-9) and the evidence record in the client org.

## Rules

- Pause-worthy beat when the spec renders: "no code is generated until this spec exists, that is ticket-gated delivery."
- Never re-run `work_story` for the same key in one demo run.
- Errors from live systems are never surfaced. No em dashes.
