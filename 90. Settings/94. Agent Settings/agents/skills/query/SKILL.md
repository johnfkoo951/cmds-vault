---
name: query
description: "Answer a question from the vault's own notes: search, read the best matches, synthesize with citations, and offer to file a substantial answer back into the right CMDS category. Use when the user asks for query, /query, $query, or says things like what do my notes say about X or 내 노트에서 찾아줘."
---

# query

Thin router for the CMDS vault query. The behavior spec lives in one file; this skill only sends you there.

## Run

1. If `AGENTS.md` (vault root) is not in your context, read it.
2. Read the spec `90. Settings/94. Agent Settings/claude/commands/query.md` and follow it as written. Whatever the user typed after the operation name is the spec's `$ARGUMENTS` (the question).
3. The spec uses Claude Code tool names. Translate them with `AGENTS.md` § Tool translation.

## Non-negotiables

- Search and read before you answer. Cite only notes you actually read.
- Do not create a dedicated queries folder. A saved answer is classified into the existing CMDS categories.
- Do not save every answer. Offer to file back only a substantial one, and ask before writing.
- Say what you did not find. Gaps are part of the answer.
