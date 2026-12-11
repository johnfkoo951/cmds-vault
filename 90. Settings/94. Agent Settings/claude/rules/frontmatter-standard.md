# Frontmatter Standard (Required Properties)

Every note in this vault MUST include these 7 required properties:

```yaml
---
type:           # Note type (note, meeting, people, terminology, curriculum, channel, CMDS, etc.)
aliases: []     # Alternative names (array format)
description: "" # 1-2 sentence English summary for LLMs — ALWAYS wrap in double quotes (see rules #6–#7)
author:
  - "[[Me]]"      # Author as quoted wikilink array ([[Me]] is the starter placeholder until the WELCOME ritual)
date created:   # YYYY-MM-DD or YYYY-MM-DDTHH:mm (ISO 8601)
date modified:  # YYYY-MM-DD or YYYY-MM-DDTHH:mm (ISO 8601)
tags: []        # Relevant tags (array format)
---
```

Author convention: user-created notes use `"[[Me]]"` (replaced with your name by the WELCOME ritual). The system files keep `"[[구요한]]"` as upstream attribution. Do not change either while editing something else.

## Edit Boundary — the frontmatter is not "the top"

When a note starts with `---`, everything up to the closing `---` is the **metadata block**. The editable body starts on the line after it.

- "Add this at the very top", "맨 위에", "문서 최상단에" all mean the **first line of the body** (below the closing `---`). Nothing goes above the opening `---`.
- If even one line lands above the opening `---`, the block is no longer frontmatter. The Properties panel disappears and the YAML renders as body text.
- A body edit does not touch frontmatter fields. Do not fix the title, add tags, or update dates while making an unrelated edit.
- When you add frontmatter to a note that has none, start on line 1. Do not leave even a blank line above it.

This rule comes from a real failure: an LLM read "the top" as file offset 0 and inserted text above the opening `---`.

## Rules

1. **Wikilinks in YAML must be quoted**: `"[[link]]"` not `[[link]]`
2. **Date format**: Always ISO 8601 — `YYYY-MM-DD` or `YYYY-MM-DDTHH:mm`
3. **Array format**: Use hyphen + space for arrays (author, tags, aliases)
4. **CamelCase for compound words**: `myRate`, `totalPage`, `startReadDate` (⚠️ `rating` 사용 금지 → 반드시 `myRate`)
5. **Status values** (5 options): `unread` / `reading` / `inProgress` / `completed` / `archived`
6. **`description` must be in English**: 1-2 sentences describing what the note contains and when an LLM should reference it. This is a machine-readable hint for AI agents (Claude Code, Gemini CLI, ChatGPT, etc.) to decide relevance in future sessions. Write it as a skill/tool description — specific, action-oriented, no fluff.
	- ✅ Good: `"Meeting minutes from the 2026-04-07 project retrospective. Contains the feedback summary and next-action items."`
	- ❌ Bad: `"회의록입니다"` (Korean, non-descriptive)
	- ❌ Bad: `"This is a note"` (no signal for relevance)
7. **`description` must be wrapped in double quotes `"..."`**: Long free-text strings (esp. `description`) must always use double-quote form. YAML 1.2 forbids `": "` (colon + space) and `" #"` (space + hash) inside plain (unquoted) scalars — they silently break the parser, causing description to truncate or corrupt all subsequent frontmatter fields. This is not a style preference; it is a parser-correctness requirement.
	- ✅ Safe: `description: "Draft curriculum ... Operations: 3 main + 6 assistants ..."`
	- ❌ Breaks Obsidian Properties panel: `description: Draft curriculum ... Operations: 3 main ...` (plain scalar with embedded `: `)
	- **Rule of thumb**: if the value contains any `:`, `#`, `[`, `]`, `{`, `}`, `,`, `&`, `*`, `?`, `|`, `>`, `!`, `%`, `@`, or spans beyond a short phrase, quote it. For multi-line text use `>-` (folded) or `|-` (literal) block scalars instead.
8. **No numeric tags**: Obsidian tags must contain at least one non-numeric character. Numeric-only values in `tags:` (e.g. `2`, `15`, `22`) break the Properties panel rendering (yellow warning). Never harvest body references like `#2` / `#22` (item numbers, issue numbers) into `tags:` — they are not tags. In the **body**, when you write a `#number` reference, wrap it in backticks — `` `#22` `` — so Obsidian does not parse it as a tag.
	- ✅ `tags:` as a hyphen array (`- project-alpha` / `- research`) + body: ``see item `#22` ``
	- ❌ `tags: [project-alpha, 2, 22, 15]` / body: `see item #22` (harvested as a tag → Properties breaks)

## Optional Properties

- `CMDS:` — CMDS category reference (quoted wikilink)
- `index:` — Index reference (quoted wikilink)
- `status:` — One of 5 standard values above
- `wikiVaultRelated:` / `mainVaultRelated:` — cross-vault references. A note in this vault that points to a satellite (wiki) page uses `wikiVaultRelated:`; a satellite page that points back uses `mainVaultRelated:`. Values are arrays of advanced-uri markdown links. Format: [[90. Settings/94. Agent Settings/claude/rules/wikilink-rules|wikilink-rules]] §6.
- `model:` / `effort:` — **AI-written notes**: a note that an agent wrote or drafted records the exact model ID and reasoning effort — `model: "<exact-model-id>"` · `effort: "high"`. `author:` stays the vault owner (`"[[Me]]"`); the model field is the record of the AI writer. Fill `model:` on every note an agent creates (for example under `00. Inbox/03. AI Agent/`), so human-written and agent-written notes can be told apart without guessing from the folder.

### `CMDS:` vs `index:` — Direction Rule ⚠️

Per 🏛 CMDS Guide (authoritative):

| Property | Points to | Examples |
|----------|-----------|----------|
| `CMDS:` | **📚 specific subcategory** (2nd-level, N01–N99) | `"[[📚 102 Topics]]"`, `"[[📚 210 Literature Reviews]]"`, `"[[📚 240 Books]]"`, `"[[📚 491 Codes]]"`, `"[[📚 840 Lectures]]"` |
| `index:` | **🏷 Index note** (an aggregator note; the starter ships none, so create one the first time you need it) | `"[[🏷 Research Notes]]"`, `"[[🏷 Meeting Notes]]"`, `"[[🏷 Books]]"`, `"[[🏷 People]]"`, `"[[🏷 Prompts]]"`, `"[[🏷 Syntax and Codes]]"`, `"[[🏷 Lecture Notes]]"` |

**Common mistakes to avoid**:

- ❌ `CMDS: "[[📖 100 Themes]]"` (📖 top-level is conceptual; never a frontmatter value)
- ❌ `index: "[[📚 102 Topics]]"` (📚 belongs in `CMDS:`, not `index:`)
- ✅ `CMDS: "[[📚 102 Topics]]"` + `index: "[[🏷 Research Notes]]"`

**Exception — system files**: the 6 system files (CLAUDE.md, AGENTS.md, CMDS.md, 🏛 CMDS Guide, 🏛 CMDS Head Quarter, DESIGN.md) are vault-top-level navigation documents and MAY use 🏛 hub notes (`"[[🏛 CMDS Head Quarter]]"`, `"[[🏛 CMDS Guide]]"`) in `index:`. Normal notes still use 🏷 Index notes only. Do not "fix" system-file frontmatter to 🏷.

**Default 🏷 per CMDS range** (pick the closest fit, override if content dictates):

| CMDS range | Default `index:` |
|------------|-----------------|
| `📚 10X` (Themes) | `[[🏷 Research Notes]]` |
| `📚 2XX` (Literature) | `[[🏷 Research Notes]]` · `[[🏷 Books]]` for 240 |
| `📚 491 Codes` · `📚 493 Scripts` | `[[🏷 Syntax and Codes]]` |
| `📚 492 Prompts` | `[[🏷 Prompts]]` |
| `📚 5XX` (Products) | `[[🏷 Guideline]]` · `[[🏷 References]]` |
| `📚 6XX` (Specialties) | `[[🏷 Research Notes]]` |
| `📚 802 Articles` | `[[🏷 Draft Article]]` · `[[🏷 Outcomes]]` |
| `📚 840/841` (Lectures/Curriculum) | `[[🏷 Lecture Notes]]` |
| `📚 831 Consulting` | `[[🏷 Meeting Notes]]` · `[[🏷 Project Notes]]` |
| `📚 820 Research` | `[[🏷 Research Notes]]` |

The 📖 top-level names (📖 100 Themes, 📖 200 Literature …) are **conceptual labels** used in prose and UI copy, never inside frontmatter wikilinks.
