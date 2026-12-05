---
name: inbox
description: "Scan the 00. Inbox subfolders read-only, show a count snapshot, and route the user to the right CMDS operation (connect, merge, develop, share). Use when the user asks for inbox, /inbox, $inbox, or says things like what is in my inbox or 인박스 정리 뭐부터 할까."
---

# inbox

Thin router for the CMDS inbox scanner. The behavior spec lives in one file; this skill only sends you there.

## Run

1. If `AGENTS.md` (vault root) is not in your context, read it.
2. Read the spec `90. Settings/94. Agent Settings/claude/commands/inbox.md` and follow it as written. Whatever the user typed after the operation name is the spec's `$ARGUMENTS`.
3. The spec uses Claude Code tool names. Translate them with `AGENTS.md` § Tool translation.

## Non-negotiables

- Read-only. Never move, rename, delete or edit inbox files.
- Scan titles and frontmatter only. Do not read file bodies in full.
- Ask the user where to go next. Do not assume they want everything processed.
- Raw clippings go to connect or merge first, not to develop or share.
