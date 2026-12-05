---
name: status
description: "Show a read-only one-screen snapshot of the vault by CMDS Process stage: note counts per stage, inbox size, recent activity, and a suggested next action. Use when the user asks for the vault status, /status, $status, or says 볼트 상태 보여줘 (in Codex, /status is the built-in session status, so use $status there)."
---

# status

Thin router for the CMDS vault snapshot. The behavior spec lives in one file; this skill only sends you there.

## Run

1. If `AGENTS.md` (vault root) is not in your context, read it.
2. Read the spec `90. Settings/94. Agent Settings/claude/commands/status.md` and follow it as written. Whatever the user typed after the operation name is the spec's `$ARGUMENTS`.
3. The spec uses Claude Code tool names. Translate them with `AGENTS.md` § Tool translation.

## Non-negotiables

- Read-only. Never writes.
- Counts and timestamps only. Do not read file contents.
- No dialogs. Print one screen.
- End with the suggested next action.
