---
name: share
description: "Turn accumulated notes into an external-facing output (article, slides, post, document) by picking an installed writing or formatting skill and delegating to it. Use when the user asks for share, /share, $share, or says things like turn this into slides or 이걸 글로 내보내줘."
---

# share

Thin router for the CMDS Share stage. The behavior spec lives in one file; this skill only sends you there.

## Run

1. If `AGENTS.md` (vault root) is not in your context, read it.
2. Read the spec `90. Settings/94. Agent Settings/claude/commands/share.md` and follow it as written. Whatever the user typed after the operation name is the spec's `$ARGUMENTS`.
3. The spec uses Claude Code tool names. Translate them with `AGENTS.md` § Tool translation.

## Non-negotiables

- Share orchestrates. It does not write the content itself; it delegates to a specialized skill.
- Resolve the source notes first, so the output stays traceable and can be back-linked.
- Delegate only to a skill that is actually installed. If none fits, tell the user instead of improvising.
- If the user already named the format, do not ask for it again.
- Propose where the output should live. Do not move it yourself.
