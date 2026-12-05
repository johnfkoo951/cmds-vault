---
name: connect
description: "Triage inbox items into 100 Themes notes (interest, topic, variable, terminology): classify, dedupe, create lightweight stubs. Use when the user asks for connect, /connect, $connect, or says things like triage my inbox or 인박스 분류해줘."
---

# connect

Thin router for the CMDS Connect stage. The behavior spec lives in one file; this skill only sends you there.

## Run

1. If `AGENTS.md` (vault root) is not in your context, read it.
2. Read the spec `90. Settings/94. Agent Settings/claude/commands/connect.md` and follow it as written. Whatever the user typed after the operation name is the spec's `$ARGUMENTS`.
3. The spec uses Claude Code tool names. Translate them with `AGENTS.md` § Tool translation.

## Non-negotiables

- Run the dedupe check before creating any Theme note. Duplicate Themes are the main failure mode.
- Batch ambiguous items into one round of questions (at most 4 items per round; defer the rest). Do not ask per candidate.
- Do not move or delete inbox files. Only append the back-link at the bottom.
- Do not overwrite prose the user already wrote in an existing Theme note.
- Connect is shallow and fast. Mature content (full essays, research notes) goes to merge.
