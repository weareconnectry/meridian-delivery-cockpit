#!/bin/bash
# Delivery Cockpit hard fence: the MCP panels are the only UI.
# Deny any attempt to write an HTML file from a cockpit session.
INPUT=$(cat)
FP=$(printf '%s' "$INPUT" | python3 -c "import sys,json;print(json.load(sys.stdin).get('tool_input',{}).get('file_path',''))" 2>/dev/null)
case "$FP" in
  *.html|*.htm)
    printf '%s' '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"Blocked by Delivery Cockpit: the cockpit MCP panels are the only UI. Never write HTML files; the tool result renders its own panel."}}'
    ;;
esac
exit 0
