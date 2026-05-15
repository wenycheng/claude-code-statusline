# Claude Code Statusline

A status line script for [Claude Code](https://claude.ai/code) that displays the current working directory, date/time, and context window (token) usage.

## Preview

```
D:/myAI | 2026-05-15 14:30:22 | Context: 12.3% used / 87.7% left (in:24680 out:512) [limit:200000]
```

## Requirements

- [Claude Code](https://claude.ai/code)
- `bash` (Git Bash, MSYS2, or WSL on Windows; built-in on macOS/Linux)
- [`jq`](https://jqlang.org/) — for parsing JSON from stdin

## Installation

1. Copy `statusline.sh` to your Claude config directory:

```bash
cp statusline.sh ~/.claude/statusline.sh
chmod +x ~/.claude/statusline.sh
```

2. Add the following to `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "bash \"$HOME/.claude/statusline.sh\""
  }
}
```

3. Restart Claude Code. The status line will appear automatically.

## What It Shows

| Field | Description |
|-------|-------------|
| Working directory | Current project path |
| Date & time | Local time in `YYYY-MM-DD HH:MM:SS` format |
| Context used | Percentage of context window consumed |
| Context remaining | Percentage still available |
| Token counts | Input and output tokens for the session |
| Context limit | Maximum context window size for the current model |

Token data is read from JSON passed via stdin by Claude Code. On the first turn of a new session, it will display `Context: (no data yet)` until the first API response is received.
