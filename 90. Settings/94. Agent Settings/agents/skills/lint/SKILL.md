---
name: lint
description: "Health-check the vault by CMDS Process stage (inbox, connect, merge, develop, share, all) and report orphans, broken wikilinks, stale items and frontmatter gaps, fixing only on confirmation. Use when the user asks for lint, /lint, $lint, or says things like check my vault or 볼트 점검해줘."
---

# lint

Thin router for the CMDS vault health check. The behavior spec lives in one file; this skill only sends you there.

## Run

1. If `AGENTS.md` (vault root) is not in your context, read it.
2. Read the spec `90. Settings/94. Agent Settings/claude/commands/lint.md` and follow it as written. Whatever the user typed after the operation name is the spec's `$ARGUMENTS` (the scope).
3. The spec uses Claude Code tool names. Translate them with `AGENTS.md` § Tool translation.

## Non-negotiables

- Report first. Apply a fix only after the user confirms that specific fix.
- Default to one scope. Run `all` only when the user asks for it.
- Work from file lists and frontmatter. Do not read every file in full.
- Do not flag daily notes (`00. Inbox/01. Daily Notes/`) as orphans.
- Do not propose deleting seed links (links to notes that are not written yet).
