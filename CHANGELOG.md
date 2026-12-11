---
type: documentation
aliases:
  - CMDS Starter Kit Changelog
  - cmds-vault changelog
description: "Version history for the cmds-vault public starter kit. Tracks releases, frontmatter syncs from the mothership, and skill additions. Reference when checking what changed between starter-kit versions."
author:
  - "[[구요한]]"
date created: 2026-04-28
date modified: 2026-12-12
tags:
  - CMDS
  - changelog
  - cmds-vault
---

# Changelog

All notable changes to the cmds-vault starter kit are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project uses [Semantic Versioning](https://semver.org/).

## [1.4.0] — 2026-12-12

Minor release — the 8 CMDS operations can now be run from agents other than Claude Code, the rule set grows from 7 files to 9, and the setup scripts cover the new links and the Windows / ZIP path.

### Changed
- **Setup scripts** (`setup-agent-links.sh`, `setup-agent-links.ps1`) — handle 5 links instead of 4 (`.agents/skills` added) and copy a missing `.gemini/settings.json` from `local-files/` without ever overwriting an existing one. `--check` reports a missing local file as `MISSING`. The PowerShell script gains `-Check`, tries a relative symbolic link with `mklink /D` from the link's parent folder before falling back to a junction, and marks link paths that git reports as changed `skip-worktree` inside a git working tree. Checked on Windows 11 (PowerShell 5.1): the ZIP path in an elevated shell (relative symlinks), and the `git clone` path both elevated (relative symlinks) and as a standard user (junctions).
- **Rules, the 7 existing files** — brought in line with the upstream general rules, leaving out the author's paths, tools and personal examples.
	- `wikilink-rules.md`: the three reference forms (wikilink, `@` import, backticks), move / rename dependencies, the three kinds of `%%` comment, cross-vault links.
	- `frontmatter-standard.md`: edit boundary (nothing goes above the opening `---`), no numeric tags, `model:` / `effort:` for agent-written notes, example author `[[Me]]`.
	- `file-creation-rules.md`: agent lane table, `{current agent lane}`, export outputs stay outside the vault.
	- `directory-structure.md`: the tree matches the folders this kit ships, and the link section covers `.agents/skills`, `.gemini/settings.json` and Windows.
	- `mermaid-rules.md`, `video-project-workflow.md`, `indentation-rules.md`: corrections and aligned examples.
- **Commands, the 8 specs** — each opens with a one-line pointer to the AGENTS.md tool translation. `allowed-tools` now lists the tools the body uses (query: Write, Edit · lint, share: Edit · connect, inbox, merge: Skill). `/develop` writes to `{current agent lane}` instead of a hard-coded lane. `/lint` adds a folder-number collision check and no longer proposes deleting seed notes (links to notes not written yet). `/inbox` lists the folders this kit ships, `08. Capture` included. `/share` delegates only to installed skills and says so when one is missing. `/query` adds a rule for Korean `lex` keywords.
- **Cross-vault field** — a note in this vault points at a wiki-vault page with `wikiVaultRelated` (an array of advanced-uri Markdown links). `mainVaultRelated` is kept for the opposite direction, wiki to main.
- **System files** — the kit states 6 system files with precedence 1 to 6 (DESIGN.md is 6) everywhere. Subcategory count 91 → 87. `90. Settings/91. Templates/` → `90. Settings/97. Templates/`, because `91.` is taken by Skills here. DESIGN.md's header and system-file table follow the kit (no ANTIGRAVITY link). CLAUDE.md and WELCOME.md point other-agent users to AGENTS.md. Micro-versions: CLAUDE 3.8 / AGENTS 2.8 / CMDS 2.8 / 🏛 CMDS Guide 2.8 / 🏛 CMDS Head Quarter 1.7 / DESIGN 1.5.
- **README** — "Agent settings" covers the 5 links and the Windows procedure. "Updating" no longer tells you to `cp` upstream files over the kit: the kit text is rewritten for a starter, so take a new release or bring over a single rule by hand.

### Added
- **`.agents/skills/`** (symlink to `90. Settings/94. Agent Settings/agents/skills/`) — 8 skill routers: `connect`, `merge`, `develop`, `share`, `inbox`, `lint`, `query`, `status`. A router holds no steps. It sends the agent to the one spec in `90. Settings/94. Agent Settings/claude/commands/<op>.md`. Codex, Antigravity, Gemini CLI, Cursor and other agents that read `.agents/skills` discover them. No `.codex/` folder is shipped.
- **`.gemini/settings.json`** — sets `context.fileName` to `["AGENTS.md", "GEMINI.md"]` so that Gemini CLI reads AGENTS.md. A source copy lives in the new `90. Settings/94. Agent Settings/local-files/` folder for machines where the dot-folder did not arrive.
- **AGENTS.md harness sections** — "Rule files — read before you write" (the 9 rule files and when to read each), "Running CMDS operations in your harness" (how each agent calls an operation), "Tool translation" (Claude Code tool names mapped to Codex, Antigravity and Gemini CLI), "Output lanes", "First-run check". The `@.claude/rules/…` import lines are gone from AGENTS.md, since only Claude Code resolves them. The file is kept under 20,000 bytes.
- **`.gitattributes`** — `*.sh` keeps LF line endings on every checkout, so the setup script does not break under Git for Windows' `core.autocrlf`.
- **Two rule files** — `blank-line-rules.md` (tight Markdown, a blank line before tables, separate callouts) and `file-move-rules.md` (what to record, update and preserve when a note or folder is moved or renamed).
- **README** — a "Use it with your agent" section (what each agent reads on its own, how to run an operation, what to do once) and a Korean edition, `README.ko.md`.

### Fixed
- **Home-directory paths in shipped files** — three absolute paths (CLAUDE.md, 🏛 CMDS Head Quarter.md, `91. Skills/cmds-llm-wiki/README.md`) replaced with placeholders.
- **`.gitignore`** — the two quoted lines for `90. Settings/95. History/` and `90. Settings/96. Logs/` never matched. The quotes are removed.
- **`setup-agent-links.ps1`** — a relative symbolic link was never created, even with the rights for it, because `New-Item -ItemType SymbolicLink` resolves a relative target against the current location. The script always ended up with junctions.
- **CLAUDE.md note-creation snippet** — the heredoc was quoted (`<< 'EOF'`), so `$(date …)` was written out literally. Now `<< EOF`.
- **`mermaid-rules.md`** — shape table corrected (`[/label\]` is a trapezoid).
- **Stale counts** — README said 8 shared rules (there were 7, now 9), WELCOME listed 4 bundled skills (there are 15). The bundled `cmds-maintenance` skill still wrote "91 categories" into the Head Quarter (now 87), and `cmds-onboarding` scanned `91. Templates` (now `97. Templates`).
- **Block link syntax** — `wikilink-rules.md` and AGENTS.md showed `[[Note Name^block-id]]`. The working form is `[[Note Name#^block-id]]`.
- **CLAUDE.md import lines** — `@🏛 CMDS Guide` and `@🏛 CMDS Head Quarter` never loaded (no extension, a space in the name). They are plain links now. The `@AGENTS.md` import (and the self-import `@CLAUDE.md`) is removed as well, so Claude Code no longer loads AGENTS.md. If you added your own Claude Code instructions to AGENTS.md, move them to CLAUDE.md. The header says that only `CMDS.md` is imported. A new note tells Claude Code that the bundled skills in `90. Settings/91. Skills/` are not registered with the `Skill` tool and are run by reading their `SKILL.md`.
- **Manual link commands** in `directory-structure.md` — `ln -s` followed an existing link and left a broken link inside the canonical folder, and the block misfired when `.claude/` did not exist. Now `ln -sfn` from the vault root. The block is also guarded: with a wrong path, or in a folder that is not the vault root, it does nothing. Before, a failed `cd` let the following lines act on the `.claude` and `.agents` folders of the current directory.
- **`.obsidian/hotkeys.json`** — 6 Templater bindings pointed at template files this kit does not ship (one file name carried a person's name). Removed, 73 → 67 bindings.
- **DESIGN.md** — links to notes that exist only in the author's vault are plain text now, and the anti-pattern list no longer names the author's clients or private memory files.
- **Folder summaries** — 🏛 CMDS Guide and CMDS.md list `08. Capture` and `93. Gobi Settings`, which ship with the kit. 🏛 CMDS Head Quarter's `90. Settings/` line names Gobi Settings in place of Templates. The README structure tree shows 15 skills, the prompts with `Book/`, and `93. Gobi Settings`.
- **Leftovers from the author's vault** — `connect.md` named a note that is not in this kit, `query.md` cited a private memory rule, `orchestrator.yaml` wrote to a machine-specific lane folder, and the bundled `cmds-llm-wiki` skill linked to a folder outside the vault. They now use kit paths or public links. The same skill's naming note says where its query file names differ from the wiki kit.
- **System-file lists** — the attribution lists in CLAUDE.md, AGENTS.md, CMDS.md and WELCOME.md include DESIGN.md, and the v2 field list in CLAUDE.md includes `sourceInbox`.
- **Gobi CLI link** in README — `github.com/gobi-ai/cli` returns 404. The link now points to the public repository `github.com/gobi-ai/gobi-cli`.

### Why
v1.3.0 exposed the commands only through `.claude/`, which only Claude Code reads. AGENTS.md named other agents as its audience, but its `@` import lines are Claude Code syntax, so the rule text did not reach them. This release keeps one spec per operation and adds a thin layer for each harness on top of it: routers in `.agents/skills`, a rule-file table and a tool-name table in AGENTS.md, and one settings file for Gemini CLI. On Windows, a ZIP extract leaves every link as a text file, so the setup script is the required first step there.

### Upgrade
Pull or unzip the new version, then run the setup script once.

- macOS / Linux: `bash "90. Settings/94. Agent Settings/setup-agent-links.sh"`
- Windows: `powershell -ExecutionPolicy Bypass -File "90. Settings\94. Agent Settings\setup-agent-links.ps1"`

Notes created by earlier `/merge` or `/query` runs may carry a text-form `mainVaultRelated`. New notes get `wikiVaultRelated`. Convert old entries when you next edit them. The format is in `wikilink-rules.md` §6.

### Also included since 1.3.0
- **PR #18 (2026-10-31)** — frontmatter sync from mothership v4.12.0–v4.16.0 (two sync commits: v4.12.0, then v4.13.0–v4.16.0). Frontmatter only; starter body unchanged. It was merged after v1.3.0 without a changelog entry.

## [1.3.0] — 2026-10-10

Minor release — agent settings move to a canonical visible folder; `.claude/` becomes symlinks. Same pattern now runs in the author's main vault and LLM Wiki satellite.

### Changed
- **`.claude/rules/` (7 files) moved to `90. Settings/94. Agent Settings/claude/rules/`**, and the duplicate `.claude/commands/` copies (identical to the canonical ones) were removed. `.claude/agents`, `.claude/commands`, `.claude/rules`, `.claude/skills` are now relative symlinks to `90. Settings/94. Agent Settings/claude/…` (git mode 120000). File contents are unchanged except `directory-structure.md`.
- **`directory-structure.md`** — new "점폴더 동기화 정책" section (why dot-folders are not synced, the 5 rules) and relative-symlink setup instead of absolute `<vault-path>` links.
- **README** — "Symlink the .claude/ folder (advanced, optional)" replaced by "Agent settings: canonical folder + `.claude/` symlinks" (why, setup, Windows, upgrade). WELCOME's onboarding exclude list now names the canonical folder.

### Added
- **`90. Settings/94. Agent Settings/setup-agent-links.sh`** — creates/repairs the links, moves files from an old `.claude/` layout into empty canonical folders, backs up differing folders as `*_backup-<timestamp>`, `--check` verify mode.
- **`setup-agent-links.ps1`** — Windows version; falls back to directory junctions when symlink rights (Developer Mode / admin) are missing. Not yet run on a Windows machine — please report issues.

### Why
Obsidian Sync never syncs dot-folders except `.obsidian`. Live-syncing them another way risks `.git` corruption, secrets from `settings.local.json`/`sessions/` spreading, machine-specific hook paths executing elsewhere, symlinks being replicated as real folders and drifting, and cache churn / JSON merge conflicts. Shareable config lives in a normal synced folder; each machine recreates the links once; machine-local settings never sync.

### Upgrade
Pull or unzip the new version, then run `bash "90. Settings/94. Agent Settings/setup-agent-links.sh"` once.

## [1.2.2] — 2026-07-13

Patch release — inbox folder restructure synced from mothership v4.9.5.

### Changed
- **`00. Inbox/08. Unlisted/` → `08. Transcripts/`** — the unused Unlisted placeholder is repurposed as a raw-transcript landing zone with per-source lanes: `08-1. Plaud/`, `08-2. STT/`, `08-3. Manual/`. Two-layer design: this inbox folder is a *queue* (healthy when empty); processed transcript originals belong in an archive folder (mothership convention: `40. Docs/44. Transcripts/`) or their project folder.
- Docs updated to match: `🏛 CMDS Guide.md` folder tree, `CMDS.md` inbox list, `.claude/rules/directory-structure.md` (also drops the stale STT mention from `06. Automation`), and both `inbox.md` command copies.

### Notes
- `08. Capture/` (orchestrator.yaml placeholder) is intentionally untouched; the 08-number collision it creates with the new `08. Transcripts/` is a pre-existing numbering issue to resolve in a future minor release.

## [1.2.1] — 2026-07-03

Patch release — no new files or capabilities; trigger aliases and documentation corrections accumulated since v1.2.0. Cut primarily to unstick the GitHub Releases channel, which had been serving v1.0.0 as Latest while tags advanced to v1.2.0.

### Added
- **cmds-onboarding skill triggers** — '온보딩해줘' and '처음 시작할게' now invoke the onboarding skill (Korean first-run phrases).

### Fixed
- **🏛 CMDS Guide.md author-attribution rule** — DESIGN.md added to the system-file enumeration (`CLAUDE/AGENTS/CMDS/Guide/HQ/DESIGN/WELCOME/README`). It was shipped as the 6th public system file in v1.2.0 but omitted from this list, so onboarding users could mistake it for a user note and overwrite its upstream `author: [[구요한]]` with `[[Me]]`. (Found by the 2026-07-02 mothership system-files audit; merged via PR #14.)
- CHANGELOG `[1.2.0]` compare-link base corrected (v1.1.0 → v1.1.1).

## [1.2.0] — 2026-05-30

### Added
- **DESIGN.md** — added as the 6th public system file, mirroring the mothership's 8→9 restructure (v4.9.0). The kit now grafts 6 of the mothership's 9 system files (ANTIGRAVITY.md remains excluded as Gemini-vendor-specific).

### Changed
- Self-description updated from "5 system files" to "6 system files" across README, WELCOME, CLAUDE.md, CMDS.md.
- Version manifest aligned: `VERSION` → 1.2.0, README `template-version` → 1.2.0, body banners → 2026-05-30.

## [1.1.1] — 2026-05-27

### Changed
- Frontmatter sync from mothership **v4.8.0** (system-file micro-versions: CLAUDE 3.4 / AGENTS 2.4 / CMDS 2.4 / 🏛 CMDS Guide 2.4 / 🏛 CMDS Head Quarter 1.3). Frontmatter only; starter body unchanged.

## [1.1.0] — 2026-05-05

### Added
- **cmds-llm-wiki skill** — Karpathy's LLM Wiki pattern as a sister skill (Session 2.5 prep).
	- 7-stage workflow: ingest → connect → merge → develop → share → lint → status
	- `cmds-llm-wiki/` skill directory with SKILL.md, references, templates
	- 18 web clipper templates for raw source capture
	- 3-layer architecture: Raw Sources → Wiki → Queries

## [1.0.0] — 2026-05-02

### Added
- Initial public release of cmds-vault starter kit.
- 5 system files (CLAUDE.md, AGENTS.md, CMDS.md, 🏛 CMDS Guide.md, 🏛 CMDS Head Quarter.md) adapted from cmds-system-files.
- `.claude/` agent configuration (commands, rules, skills).
- BRAIN.md / BRAIN_PROMPT.md Gobi persona files.
- `90. Settings/` templates and configuration.
- Boldsign + share link removal across all files.
- gobi onboarding/maintenance/cmds skills.
- orchestrator.yaml.

[1.4.0]: https://github.com/johnfkoo951/cmds-vault/compare/v1.3.0...v1.4.0
[1.3.0]: https://github.com/johnfkoo951/cmds-vault/compare/v1.2.2...v1.3.0
[1.2.2]: https://github.com/johnfkoo951/cmds-vault/compare/v1.2.1...v1.2.2
[1.2.1]: https://github.com/johnfkoo951/cmds-vault/compare/v1.2.0...v1.2.1
[1.2.0]: https://github.com/johnfkoo951/cmds-vault/compare/v1.1.1...v1.2.0
[1.1.1]: https://github.com/johnfkoo951/cmds-vault/compare/v1.1.0...v1.1.1
[1.1.0]: https://github.com/johnfkoo951/cmds-vault/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/johnfkoo951/cmds-vault/releases/tag/v1.0.0
