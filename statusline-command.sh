#!/usr/bin/env bash
# claude-monitor status line script
# Displays context window usage percentage

input=$(cat)

used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
model=$(echo "$input" | jq -r '.model.display_name // "unknown"')
session=$(echo "$input" | jq -r '.session_name // "unnamed"')

if [ -n "$used" ]; then
  # Build a simple usage bar
  used_int=$(printf "%.0f" "$used")
  filled=$((used_int / 5))
  empty=$((20 - filled))
  bar=""
  for ((i=0; i<filled; i++)); do bar="${bar}#"; done
  for ((i=0; i<empty; i++)); do bar="${bar}-"; done
  printf "[claude-monitor] %s | %s | [%s] %.0f%% used" "$model" "$session" "$bar" "$used"
else
  printf "[claude-monitor] %s | %s | context: N/A" "$model" "$session"
fi