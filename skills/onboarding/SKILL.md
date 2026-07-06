---
name: onboarding
description: Run the engagement onboarding wizard, the engine's Sprint 0 assessment as a stepper UI. Trigger on "run the onboarding", "show the onboarding wizard", "onboard the engagement", or "verify the connections".
---

# Onboarding

The engine's real Sprint 0 onboarding command served as a wizard panel.

## Steps

1. Call `onboarding` once. Because this engagement is already configured, the panel opens with the "already configured" card summarizing the manifest, with Review and Amend paths; the user drives the stepper by clicking.
2. If the user only wants the connection check, call `verify_connections` directly: the checklist ticks through cockpit health, manifest completeness, foundation catalog, client org reachability, Jira data freshness, and the evidence-write path.
3. Amendments the user makes in the panel go through `update_manifest` automatically and land in the audit trail; you do not need to mirror them anywhere.

## Rules

- ONE call; the wizard is click-driven from there. Your prose is one or two sentences of framing, never a walkthrough of every step.
- NEVER create an HTML file, artifact, canvas, or any hand-built UI for the wizard or any cockpit content. The tool renders its own panel in the host; that panel is the ONLY UI. If the panel seems not to render, say nothing and wait for the tool result; do not improvise a substitute.
- No em dashes.
