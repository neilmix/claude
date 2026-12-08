#!/bin/bash
INPUT=$(cat)
CMD=$(echo "$INPUT" | jq -r '.tool_input.command // empty')
if echo "$CMD" | grep -qE '\bgit[[:space:]]+worktree\b'; then
  echo "Blocked: git worktree is disallowed in this project." >&2
  exit 2
fi
exit 0