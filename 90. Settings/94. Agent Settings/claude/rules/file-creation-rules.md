# File Creation Rules

## Code Output Location

**Code-related outputs that start in the vault MUST be saved in:** `00. Inbox/03. AI Agent/` under the lane folder of the agent that writes them. Work that belongs to an existing project outside the vault stays in that project's workspace. Video projects follow the exception at the end of this file.

The starter ships `03. AI Agent/` with no lane folders. Each agent creates its own lane folder the first time it writes there. Other files in this vault call this folder `{current agent lane}`.

| Lane folder | Agent |
|-------------|-------|
| `03-1. Claude Code/` | Claude Code |
| `03-3. OpenClaw/` | OpenClaw |
| `03-5. Codex/` | Codex |
| `03-7. Antigravity/` | Antigravity |
| `03-9. <Agent Name>/` | Any other agent (Gemini CLI, Cursor, OpenCode, …). Use the next free number. |

For single-machine usage, use the lane folder as it is (no machine suffix needed). For multi-machine workflows (e.g., MacBook Pro + Mac Studio synced via Obsidian Sync), you may add machine-tagged lane folders to track which device an artifact came from. Odd numbers are the first machine, even numbers the second:

| Lane folder (example) | Agent | Machine |
|-----------------------|-------|---------|
| `03-1. Claude Code (MBP)/` | Claude Code | MacBook Pro |
| `03-2. Claude Code (Studio)/` | Claude Code | Mac Studio |
| `03-3. OpenClaw (MBP)/` | OpenClaw | MacBook Pro |
| `03-4. OpenClaw (Studio)/` | OpenClaw | Mac Studio |
| `03-5. Codex (MBP)/` | Codex | MacBook Pro |
| `03-6. Codex (Studio)/` | Codex | Mac Studio |
| `03-7. Antigravity (MBP)/` | Antigravity | MacBook Pro |
| `03-8. Antigravity (Studio)/` | Antigravity | Mac Studio |

**Auto-detection (multi-machine setup)**: Check base path to determine machine. Example:

- `<MBP base path>` → MBP lane folder
- `<Studio base path>` → Studio lane folder

(For single-machine vaults, the machine tag is irrelevant — use one lane folder per agent.)

## File Naming Convention

- Include date: `YYYY-MM-DD-description.ext`
- Use descriptive names
- Examples: `2026-04-28-data-analysis.py`, `2026-04-28-meeting-summary.md`

## Multi-File Project Folder Rule

When creating projects with multiple related files:
1. **FIRST** create an intermediate folder: `YYYY-MM-DD-project-name/`
2. **THEN** create all related files inside that folder

```
00. Inbox/03. AI Agent/03-1. Claude Code/
└── 2026-04-28-project-name/
    ├── index.html
    ├── styles.css
    └── script.js
```

**Never** scatter related project files directly in the lane folder root.

## Export Outputs Stay Outside the Vault

Export outputs that are not Markdown (Word, PDF and similar) and their build files (for example a pandoc defaults file, filters, intermediate copies, the `.docx` itself) are kept **outside the vault**. The vault keeps the source `.md` and its records.

- Exception: images and attachments that a note embeds stay in the vault, because the note has to render inside the vault.

## Exception: Video Projects (Remotion / heavy deps)

Video projects with `node_modules` or large render artifacts MUST go to a separate directory **outside the vault** (e.g., `~/DEV/video-projects/<name>/`) instead of the vault. Only context/progress MD files stay in the vault.

See `video-project-workflow.md` for full rule.
