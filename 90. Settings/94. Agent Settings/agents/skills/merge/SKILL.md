---
name: merge
description: "Synthesize several inbox or Theme notes into one 200 Literature note (concept, framework, literature review, or personal insight) with user checkpoints. Use when the user asks for merge, /merge, $merge, or says things like synthesize these notes or 이 노트들 합쳐줘."
---

# merge

Thin router for the CMDS Merge stage. The behavior spec lives in one file; this skill only sends you there.

## Run

1. If `AGENTS.md` (vault root) is not in your context, read it.
2. Read the spec `90. Settings/94. Agent Settings/claude/commands/merge.md` and follow it as written. Whatever the user typed after the operation name is the spec's `$ARGUMENTS`.
3. The spec uses Claude Code tool names. Translate them with `AGENTS.md` § Tool translation.

## Non-negotiables

- Ask the purpose gate first. No synthesis without a stated purpose.
- Confirm the candidate set with the user before reading the candidates in depth.
- Show the draft for review before saving. Never draft and save in one step.
- After saving, back-link every source note (append at the bottom, leave the body alone).
- Many sources in, one note out. One note plus light annotation is a connect update, not a merge.
