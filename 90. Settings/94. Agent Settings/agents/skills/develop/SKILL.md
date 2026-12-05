---
name: develop
description: "Build an artifact from the vault's methods, data and expertise: code, a reusable prompt, a curriculum module, a tool doc, or a deepened specialty note. Use when the user asks for develop, /develop, $develop, or says things like build this from my notes or 이걸로 만들어줘."
---

# develop

Thin router for the CMDS Develop stage. The behavior spec lives in one file; this skill only sends you there.

## Run

1. If `AGENTS.md` (vault root) is not in your context, read it.
2. Read the spec `90. Settings/94. Agent Settings/claude/commands/develop.md` and follow it as written. Whatever the user typed after the operation name is the spec's `$ARGUMENTS`.
3. The spec uses Claude Code tool names. Translate them with `AGENTS.md` § Tool translation.

## Non-negotiables

- Code and script outputs go first to your own agent lane under `00. Inbox/03. AI Agent/` (see `AGENTS.md` § Output lanes), never straight into `30. Permanent Notes/` or another category folder.
- A multi-file project gets its own `YYYY-MM-DD-project-name/` folder inside the lane.
- Ask for the artifact type when it is unclear. The type decides the destination.
- One artifact type per run. Split a mixed request.
- If the user wants synthesis rather than an artifact, route to merge first.
