---
type: documentation
aliases:
  - AI Agents Guide
  - Gemini Codex Guide
description: "Technical guide for non-Claude AI coding agents (Gemini CLI, Codex, Cursor, Windsurf, Antigravity, OpenCode) operating in this CMDS starter vault. Lists the rule files to read, how to run the 8 CMDS operations in each harness, and the tool-name translation. Reference when any AI agent other than Claude Code is operating in the vault."
author:
  - "[[구요한]]"
date created: 2026-01-02T16:30
date modified: 2026-12-12
tags:
  - CMDS
  - system
audience: Gemini CLI, Codex, Cursor, Windsurf, Antigravity, OpenCode
scope: technical-implementation
precedence: 2
memory-type: feedback
required-for:
  - code-generation
  - file-creation
  - file-editing
optional-for:
  - search
  - analysis
token-estimate: 3200
CMDS: "[[📚 501 Obsidian]]"
index: "[[🏛 CMDS Head Quarter]]"
version: "2.8"
status: completed
changelog:
  - "2.8 (2026-12-12): cmds-vault v1.4.0 — Harness sections added (rule-file table replacing the Claude-only @ imports, per-harness invocation of the 8 operations, tool translation, output lanes, first-run check). 6 core files, canonical command path, audience adds Antigravity and OpenCode. DESIGN added to the system-file attribution list."
  - "2.7 (2026-10-31): Synced frontmatter from mothership v4.13.0–v4.16.0 (점폴더 동기화 정책·컨텍스트 다이어트 / Pele 다이어그램 시스템 / 학술 인용 규칙·내보내기 산출물 볼트 밖 / Guide 태그 노이즈 정리 / 2026-10-30 전수 감사 4회차 픽스) — date modified bumped. Starter body unchanged."
  - "2.6 (2026-09-21): Synced frontmatter from mothership v4.12.0 (agent scope 분리 — project-scope vs user-scope symlink 계층) — date modified bumped. Starter body unchanged."
  - "2.5 (2026-08-17): Synced frontmatter from mothership v4.10.0 (Periodic Agent Notes) — date modified bumped. Starter body unchanged."
  - "2.4 (2026-05-27): Synced frontmatter from mothership v4.8.0 — date modified bumped. Starter body unchanged."
  - "2.3 (2026-04-23): description 필드 double-quote 강제 규칙 추가"
  - "2.2 (2026-04-20): Project Overview를 starter vault 관점으로 재작성, 개인 식별 정보 placeholder화"
  - "2.1 (2026-04-07): 필수 프로퍼티 7개로 확장 (description 추가, English required)"
  - "2.0 (2026-04-01): @include 기반 공통 규칙 분리, 중복 60% 제거"
---

> **🔄 Last Updated: 2026-12-12** | Upstream reference: [system.cmdspace.work](https://system.cmdspace.work) (canonical CMDS conventions by 구요한 / Yohan Koo)

# AGENTS.md

<!-- Keep this file under 20,000 bytes. Antigravity reads only the first 24,000 bytes of AGENTS.md, and Codex the first 32 KiB by default. -->

This file provides guidance to AI coding agents (Gemini CLI, Codex, Cursor, Windsurf, Antigravity, OpenCode, etc.) when working with this CMDS-conventions vault. Claude Code reads [[CLAUDE]] instead.

> **📌 Related System Files (6 Core Files)** — files in the vault root. Nothing here is imported for you; open the one you need.
> - [[CLAUDE]] - Claude Code specific instructions (precedence: 1)
> - [[AGENTS]] - This file (precedence: 2)
> - [[CMDS]] - System philosophy & user context (precedence: 3)
> - [[🏛 CMDS Guide]] - Standards & templates (precedence: 4)
> - [[🏛 CMDS Head Quarter]] - Navigation hub (precedence: 5)
> - [[DESIGN]] - Visual language spec, read before producing a visual artifact (precedence: 6)

---

## Project Overview

This is a **CMDS-conventions starter vault** for personal knowledge work. It implements the CMDS framework — a comprehensive Personal Knowledge Management (PKM) system with 9 major categories (100-900 series) and the CMDS Process: **Connect → Merge → Develop → Share**.

The CMDS conventions originate from 구요한 (Yohan Koo) — see canonical reference at [system.cmdspace.work](https://system.cmdspace.work). This starter is a class-friendly graft of those conventions plus optional Gobi Desktop integration.

> **Author convention (two distinct identities)**:
> - **System files** (CLAUDE/AGENTS/CMDS/Guide/HQ/DESIGN/WELCOME/README, slash commands, rules, skills): `author: [[구요한]]` — upstream attribution to the original CMDS author. **Do not change.**
> - **User-created notes** (BRAIN.md, daily/permanent/literature notes, captures): `author: [[Me]]` is a placeholder. Run the WELCOME ritual ([[WELCOME]]) once to batch-replace `[[Me]]` with your actual name in **user-scope only**.

### Working Environments & Sync (선택)

<!-- TODO: 본인 환경에 맞춰 채울 것

| Environment | Machine | Base Path |
|-------------|---------|-----------|
| Primary | (your machine) | `~/Documents/cmds-vault` |

다중 머신 사용 시 두 번째 행을 추가하고, Obsidian Sync / iCloud / Dropbox 등으로 동기화 가능. 자세한 옵션은 [[CLAUDE]] "Working Environments" 섹션 참조.
-->

---

<!-- STATIC: 아래 규칙은 거의 변경되지 않습니다 -->

## Critical Rules

> 공통 규칙은 `.claude/rules/` 에 정의되어 있습니다. 아래는 AI 에이전트가 반드시 따라야 할 핵심 규칙입니다.

### Rule files — read before you write

The rules live in 9 separate files. Claude Code loads every file in `.claude/rules/` by itself, and `CLAUDE.md`, which only Claude Code reads, also imports 7 of them with `@path` lines. In any other harness the rule text is **not** in your context. Before you create or edit a note, read the rule files that apply to the task.

Canonical path: `90. Settings/94. Agent Settings/claude/rules/<file>.md` (`.claude/rules/` is a symlink to the same folder).

| File | Read it when |
|------|--------------|
| `indentation-rules.md` | Always, before writing any `.md` (YAML 2 spaces, body TAB) |
| `frontmatter-standard.md` | Creating a note or changing frontmatter |
| `wikilink-rules.md` | Adding links or file references, cross-vault references, handling `%%` comments |
| `blank-line-rules.md` | Writing headings, lists, callouts or tables in a note body |
| `mermaid-rules.md` | Writing a Mermaid diagram |
| `file-creation-rules.md` | Creating any file (output lane, file naming, project folders) |
| `file-move-rules.md` | Moving or renaming a file or folder |
| `directory-structure.md` | Choosing a folder (vault tree, CMDS categories 100-900, agent-settings links) |
| `video-project-workflow.md` | Starting a video project with heavy dependencies |

---

## Essential (Post-Compact)

> 컨텍스트 압축 후에도 반드시 기억해야 할 핵심 규칙:
> 1. **YAML frontmatter: 2 SPACES** / **Markdown body: TAB**
> 2. **Wikilinks in YAML: 반드시 큰따옴표** `"[[link]]"`
> 3. **코드 출력 경로**: `00. Inbox/03. AI Agent/{환경 하위폴더}/`
> 4. **필수 프로퍼티 7개**: type, aliases, **description** (English, 1-2 sentences for LLMs), author, date created, date modified, tags
> 5. **`description` 은 항상 double-quote `"..."`**: 안에 `: ` 또는 ` #` 들어가면 YAML plain scalar 파서 깨짐 → Obsidian Properties 렌더 실패
> 6. **날짜 포맷**: ISO 8601 (YYYY-MM-DD)
> 7. **Author**: System files = `[[구요한]]` (upstream attribution). User-created notes = `[[Me]]` placeholder → operator's name during WELCOME ritual.

---

## Obsidian Wikilinks

```markdown
[[Note Name]]              # Basic link
[[Note Name|Display Text]] # Aliased link
[[Note Name#Heading]]      # Heading link
[[Note Name#^block-id]]    # Block link
![[Note Name]]             # Embed file
![[image.png]]             # Embed image
```

---

<!-- DYNAMIC: 아래 내용은 주기적으로 갱신됩니다 -->

## Common Note Types

- `note` - General notes
- `terminology` - Term definitions
- `meeting` - Meeting minutes
- `people` - People profiles
- `curriculum` - Course curriculum
- `channel` - YouTube/Blog/Newsletter 채널 프로필
- `CMDS` - CMDS index pages (replaces traditional MOC concept)
- `documentation` - Technical docs

## Status Values

Standard status values (5 options):
- `unread` - Not yet processed
- `reading` - Currently reading
- `inProgress` - Work in progress
- `completed` - Finished
- `archived` - Historical reference

## File Prefixes

- 📎 - Web Clips
- 🏷 - Index pages
- 📦 - Reviews
- 🔖 - Personal outputs
- 📜 - Others' outputs
- 📈 - Code/Syntax
- 🎹 - Music
- 📘 - Books/Reference

## Templates

Templates can live in `90. Settings/97. Templates/` (not shipped by default in this starter — create as needed). Reference templates from [[🏛 CMDS Guide]] "Properties Template Examples" section. Common starting points:

- Basic Note
- Daily Note
- Meeting Minutes
- Research Note
- People Profile

---

## CMDS Process Command Suite (2026-04-14+)

This vault has 8 operations aligned with the **CMDS Process** (Connect → Merge → Develop → Share): `connect`, `merge`, `develop`, `share`, `inbox`, `lint`, `query`, `status`. Each one has a single behavior spec at `90. Settings/94. Agent Settings/claude/commands/<op>.md` (`.claude/commands/<op>.md` is the same file through a symlink). The spec is both the documentation and the prompt. The tables below use the Claude Code names (`/connect` …).

### Running CMDS operations in your harness

`.agents/skills/<op>/SKILL.md` is a thin router that sends you to the spec. How you call an operation depends on the harness:

| Harness | How to run `connect` (the other 7 work the same way) |
|---------|------------------------------------------------------|
| Claude Code | `/connect`. Claude Code reads `CLAUDE.md` and `.claude/commands/`, not this file. |
| Codex | `$connect`, or ask in plain language. The operations are skills: this kit ships no Codex slash commands, and `/status` in Codex is its built-in session status, so use `$status` for the vault snapshot. |
| Antigravity | `/connect`, or plain language. Skills are discovered automatically. |
| Gemini CLI | Plain language. Skills are discovered automatically once the folder is trusted, and `.gemini/settings.json` makes Gemini CLI read this file. |
| Cursor, Windsurf, OpenCode, GitHub Copilot, Amp, goose | Skills are discovered from `.agents/skills`, or read the spec file directly. |

If your harness does not show the skills, read the spec file and follow it as written.

### Stage commands (the 4-stage knowledge lifecycle)

| Command | Stage | Fan | Role |
|---------|-------|-----|------|
| `/connect` | Connect (📖 100 Themes) | 1→1 | Inbox item → Theme stub. Auto-classifies into interest/topic/variable/terminology. Low-friction. |
| `/merge` | Merge (📖 200 Literature) | N→1 | Multiple notes → one synthesized Literature note. Heaviest command; multi-dialog flow. |
| `/develop` | Develop (📖 300-600) | 1→1 | Apply method, build artifact (code/prompt/curriculum/specialty). Code goes to `00. Inbox/03. AI Agent/` first. |
| `/share` | Share (📖 700-800) | 1→N | Orchestrate to existing skills (writer/slide makers/etc.). Never writes content directly. |

### Cross-cutting utilities

| Command | Role |
|---------|------|
| `/inbox` | Scan inbox subfolders, route to stage command. **Read-only, router only.** |
| `/lint {scope}` | Health check by stage scope (inbox/connect/merge/develop/share/all). Read-only. |
| `/query` | Search vault + registered satellites, synthesize answer, file back to appropriate CMDS category (NOT a separate folder). |
| `/status` | One-screen stage snapshot + recommended next action. Zero dialogs. |

### When to use which

```
세션 시작 / 뭐 할지 모름             → /status
방대한 inbox에서 시작                → /inbox → 라우팅
inbox 항목 빠르게 등록               → /connect
여러 노트 합성해서 한 노트로         → /merge
방법론 적용 / 코드·프롬프트 생성     → /develop
기존 합성 → 외부 산출물              → /share
볼트에 질문 (자신의 글 + 위성 볼트)  → /query
위생 점검 (모순/orphan/stale)        → /lint
```

### Key design decisions (inherited conventions)

- **CMDS Process is the operational vocabulary** — Connect/Merge/Develop/Share is the canonical way to talk about knowledge state transitions in this vault.
- **`/inbox` and `/share` never write directly** — `/inbox` is a router, `/share` is an orchestrator.
- **`/query` results are NOT folder-isolated** — they classify into the appropriate CMDS category (usually `220 Personal Insights`, `210 Literature Reviews`, `5XX Product`) and save to `30. Permanent Notes/` or similar. There is no `30. Queries/` folder.
- **CMDS categorization is metadata, not folders**: notes live in existing folder structure (`30. Permanent Notes/`, `60. Collections/`, etc.) and are categorized via `CMDS:` and `index:` frontmatter.
- **New v2 frontmatter fields** introduced by commands: `mergePurpose`, `sourceNotes`, `wikiVaultRelated`, `developSources`, `shareSourceNotes`, `shareFormat`, `sharePurpose`, `queryOrigin`, `querySources`, `sourceInbox`. Use camelCase per frontmatter standard.
- **User dialog tool**: the specs call Claude Code's `AskUserQuestion` (`multiSelect` where applicable, max 4 options, `(Recommended)` first). For other harnesses see Tool translation below.

### Tool translation

The specs are written with Claude Code tool names. Map them to your harness. Only the Codex column was checked by running the tool. For the other two, go by the tool list your harness shows:

| Spec says | Codex | Antigravity | Gemini CLI |
|-----------|-------|-------------|------------|
| `Read` | shell read (`rg`, `sed`) | its file-read tool | `read_file` |
| `Write` / `Edit` | `apply_patch` | its file-write and file-edit tools | `write_file` / `replace` |
| `Bash` | shell | `run_command` | `run_shell_command` |
| `Grep` / `Glob` | shell (`rg`) | its search tools, or a shell search through `run_command` | `grep_search` / `glob` |

- **`AskUserQuestion`**: where your harness has no equivalent, ask one short plain-text question, and only when you are truly blocked.
- **`Skill`**: where there is no Skill tool, read that skill's `SKILL.md` and follow it. Bundled skills are at `90. Settings/91. Skills/<name>/SKILL.md`.
- Other harnesses: use your own file-read, file-edit, shell and search tools in the same roles.
- The frontmatter conventions in the spec apply unchanged, whatever the tool is called.

### Output lanes

Code outputs start in `00. Inbox/03. AI Agent/<your agent lane>/`. The starter ships `03. AI Agent/` with no lane folders, so create the folder for your agent on first use. Lane names, file naming and the project-folder rule are in `file-creation-rules.md`.

### First-run check

If `.claude/commands` or `.agents/skills` is not a folder (common after unzipping a release or cloning on Windows), the links are not set up yet. Run the setup script once:

- macOS / Linux: `bash "90. Settings/94. Agent Settings/setup-agent-links.sh"`
- Windows: `powershell -ExecutionPolicy Bypass -File "90. Settings\94. Agent Settings\setup-agent-links.ps1"`

The canonical paths in the tables above stay valid even without the links.

---

## Important Notes

1. **Use wikilinks `[[]]`** for internal references, NOT markdown links
2. **Respect existing patterns** - This is a CMDS-conventions vault with established standards
3. **Check [[CMDS]]** for system context and workflow patterns
4. **Check [[🏛 CMDS Guide]]** for detailed standards and templates

---

**For Claude Code**: See [[CLAUDE]] for Claude-specific instructions.
**For System Context**: See [[CMDS]] for system philosophy and operator profile.
