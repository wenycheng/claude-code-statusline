#!/usr/bin/env bash
# Claude Code Status Line Script
# Reads JSON context from stdin and outputs a formatted status line.
#
# Installation:
#   cp statusline.sh ~/.claude/statusline.sh
#   chmod +x ~/.claude/statusline.sh
#
# Then add to ~/.claude/settings.json:
#   {
#     "statusLine": {
#       "type": "command",
#       "command": "bash \"$HOME/.claude/statusline.sh\""
#     }
#   }
#
# See README.md for full documentation.

input=$(cat)

# --- 1. Current Working Directory ---
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // empty')
if [ -z "$cwd" ]; then
  cwd="$(pwd)"
fi

# --- 2. Current Date and Time ---
datetime=$(date "+%Y-%m-%d %H:%M:%S")

# --- 3. Token Usage ---
used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
remaining_pct=$(echo "$input" | jq -r '.context_window.remaining_percentage // empty')
in_tokens=$(echo "$input" | jq -r '.context_window.current_usage.input_tokens // empty')
out_tokens=$(echo "$input" | jq -r '.context_window.current_usage.output_tokens // empty')
ctx_size=$(echo "$input" | jq -r '.context_window.context_window_size // empty')

# Build token display string
token_str=""
if [ -n "$used_pct" ]; then
  used_fmt=$(printf "%.1f" "$used_pct")
  remaining_fmt=$(printf "%.1f" "$remaining_pct")
  token_str="Context: ${used_fmt}% used / ${remaining_fmt}% left"
  if [ -n "$in_tokens" ] && [ -n "$out_tokens" ]; then
    token_str="${token_str} (in:${in_tokens} out:${out_tokens})"
  fi
  if [ -n "$ctx_size" ]; then
    token_str="${token_str} [limit:${ctx_size}]"
  fi
else
  token_str="Context: (no data yet)"
fi

# --- Output ---
printf "%s | %s | %s" "$cwd" "$datetime" "$token_str"
