---
template-version: "1.4.0"
template-released: 2026-12-12
template-source: https://github.com/johnfkoo951/cmds-vault
template-author: "[[구요한]]"
---

# cmds-vault

**🇬🇧 English** · [🇰🇷 한국어](./README.ko.md)

> Class-ready Obsidian vault running [CMDS conventions](https://system.cmdspace.work) with [Gobi Desktop](https://gobi.app) integration baked in. Clone, open in Obsidian, start writing.

> **Template version**: `1.4.0` (released 2026-12-12). To check what version you're running: `cat VERSION` or read `template-version` in this README's frontmatter. Upstream changes are tracked in [`CHANGELOG.md`](./CHANGELOG.md). Authoritative version source: git tags on this repo.

## What this is

This vault is a **graft**:

- **Base** — [cmds-system-files](https://github.com/johnfkoo951/cmds-system-files) by Yohan Koo (CMDSPACE). The 6 system files (`CLAUDE.md`, `AGENTS.md`, `CMDS.md`, `🏛 CMDS Guide.md`, `🏛 CMDS Head Quarter.md`, `DESIGN.md`) and 9 shared rules (`.claude/rules/`) plus 8 slash commands (`.claude/commands/`) define the CMDS PKM operating model — atomic notes, frontmatter standard, 4-stage pipeline (Connect → Merge → Develop → Share), wikilink discipline.
- **Add-on** — minimal Gobi identity files (`BRAIN.md`, `BRAIN.jpg`, `BRAIN_PROMPT.md`) so the vault registers as a Gobi Brain. Skills and prompts that drive Gobi live in cmds-style `90. Settings/91. Skills/` and `90. Settings/92. Prompts/`. The `.gobi/` runtime folder is **not** shipped — `gobi init` creates it on first run.

Numeric folders (`00. Inbox/` … `90. Settings/`) are pre-created with `.gitkeep` placeholders matching `cmds-system-files/rules/directory-structure.md`. No manual setup required.

The 8 operations are not tied to Claude Code. Codex, Antigravity, Gemini CLI, Cursor and other agents reach the same specs through `AGENTS.md` and `.agents/skills/`. See [Use it with your agent](#use-it-with-your-agent).

## Quickstart

### 1. Clone and open

```bash
git clone https://github.com/johnfkoo951/cmds-vault.git ~/Documents/cmds-vault
```

Open `~/Documents/cmds-vault` in Obsidian via **Open folder as vault**.

If you downloaded the ZIP instead, or you are on Windows, run the setup script once before you start an agent. The folder links can arrive as plain text files in those cases. See [Agent settings](#agent-settings-canonical-folder-and-links).

### 2. Read [[WELCOME]] first

Before personalizing, open `WELCOME.md` in Obsidian. It walks through:

- The 6 system files (CLAUDE / AGENTS / CMDS / 🏛 CMDS Guide / 🏛 HQ / DESIGN) and what each one is for — these retain `author: "[[구요한]]"` (upstream attribution, do not change)
- How to batch-replace the `[[Me]]` placeholder with your own name in **user-scope only** (your notes, BRAIN.md, templates) — system files stay attributed to the original author
- A 5-minute first Connect → Merge → Develop → Share cycle
- Where to find the slash commands

The WELCOME doc is the canonical "first read." This README is just deployment.

### 3. Personalize the Brain

- Replace `BRAIN.jpg` with your own portrait or icon (square, 512×512+, JPG/PNG renamed to `BRAIN.jpg`).
- Edit `BRAIN.md` — fill in your name, interests, pinned notes.
- Edit `BRAIN_PROMPT.md` — set the voice your Brain uses when answering chat sessions on Gobi Space.

### 4. Connect Gobi

Install [Gobi Desktop](https://gobi.app) (or just the [CLI](https://github.com/gobi-ai/gobi-cli)), then run the four setup commands **in order**:

```bash
cd ~/Documents/cmds-vault

gobi init           # log in, create or pick a vault → creates .gobi/settings.yaml with vaultSlug
gobi space warp     # pick which Gobi space to publish to → adds selectedSpaceSlug

# tell Gobi what to sync (one-time)
mkdir -p .gobi && cat > .gobi/syncfiles <<'EOF'
/BRAIN.jpg
/BRAIN.md
/BRAIN_PROMPT.md
EOF

gobi sync           # first upload of BRAIN.{md,jpg}, BRAIN_PROMPT.md
```

The repo ships **without** `.gobi/` — `gobi init` creates it cleanly with the auto-generated `vaultSlug` (like `brave-path-zr962w`). Don't hand-edit those values.

After `gobi sync`, your Brain page appears at `https://gobispace.com/@<your-vault-slug>`.

For the full first-run flow with troubleshooting and resume logic, follow the **Gobi Onboarding** skill at:
- `90. Settings/91. Skills/gobi-onboarding/SKILL.md`

To customize what visitors see on your Brain page, run the **Create Brain Homepage (CBH)** prompt at:
- `90. Settings/92. Prompts/Create Brain Homepage (CBH).md`

CBH creates `app/home.html` from scratch. After running it, add `homepage: "[[app/home.html]]"` to `BRAIN.md` frontmatter and `/app/home.html` to `.gobi/syncfiles`, then re-sync.

### 5. Start writing

- Daily fragments → `00. Inbox/01. Daily Notes/`
- Web clippings → `00. Inbox/02. Clippings/`
- AI agent outputs → `00. Inbox/03. AI Agent/`
- Distilled notes → `30. Permanent Notes/` (after Connect → Merge → Develop)

Refer to `[[🏛 CMDS Head Quarter]]` in Obsidian for the full navigation.

## Use it with your agent

The 8 operations (connect, merge, develop, share, inbox, lint, query, status) are specified once, in `90. Settings/94. Agent Settings/claude/commands/<op>.md`. Claude Code runs those files as slash commands. Other agents reach the same specs through `AGENTS.md` and the skill routers in `.agents/skills/<op>/SKILL.md`. A router holds no steps of its own. It sends the agent to the spec.

| Agent | What it reads on its own | How to run an operation | What to do once |
|-------|--------------------------|-------------------------|-----------------|
| **Claude Code** | `CLAUDE.md`, the 9 rules in `.claude/rules/`, the 8 commands in `.claude/commands/`. It does not read `AGENTS.md` when `CLAUDE.md` exists, and it does not read `.agents/skills`. | `/connect` | Nothing after a `git clone` on macOS / Linux. |
| **Codex** | `AGENTS.md` and the skills in `.agents/skills/`. Codex reads only the first 32 KiB of `AGENTS.md` by default. This kit keeps the file under 20,000 bytes. | `$connect`, or plain language. The operations are skills: the kit ships no Codex slash commands, and `/status` there is Codex's built-in session status, so use `$status` for the vault snapshot. | Nothing extra. Codex asks whether to trust the folder the first time you open it. The skills are found either way, and the kit ships no `.codex/` config. |
| **Antigravity** (IDE, `agy` CLI) | The root `AGENTS.md`, up to 24,000 bytes per file, and the skills in `.agents/skills/`. Claude-style `@path` imports do not work there, so `AGENTS.md` lists the rule files to read. | `/connect`, or plain language | Nothing. |
| **Gemini CLI** | Only `GEMINI.md` by default. The shipped `.gemini/settings.json` adds `AGENTS.md` to `context.fileName`. Skills in `.agents/skills/` are found after you trust the folder. | Plain language | Trust the folder. If `.gemini/settings.json` is missing, run the setup script. |
| **Cursor, Windsurf, OpenCode, GitHub Copilot, Amp, goose** | The root `AGENTS.md` and `.agents/skills/`. | Through the discovered skill, or ask the agent to read the spec file and follow it. | Nothing. |

Things that hold for every row:

- **ZIP download or Windows**: run the setup script first (see [Agent settings](#agent-settings-canonical-folder-and-links)). Until then `.claude/commands` and `.agents/skills` can be plain text files, and then no agent sees the commands or the skills.
- **Tool names**: the specs are written with Claude Code tool names. `AGENTS.md` § Tool translation maps them to Codex, Antigravity and Gemini CLI.
- **Rules**: only Claude Code loads the rule files automatically. `AGENTS.md` § Rule files tells other agents which file to read before they write.
- **Fallback**: `.agents/skills` is a symlink in this kit. Codex follows it (checked with Codex CLI 0.172). For Antigravity, Gemini CLI, Cursor and the other agents this was not checked. If your agent does not show the skills, ask it to read `90. Settings/94. Agent Settings/claude/commands/<op>.md` and follow it. That path stays valid even when the links are missing.

## Layout

```
cmds-vault/
├── CLAUDE.md, AGENTS.md, CMDS.md, 🏛 CMDS Guide.md   # CMDS system files (precedence 1-4)
├── 🏛 CMDS Head Quarter.md, DESIGN.md                 # Navigation hub (precedence 5) + visual language spec (precedence 6)
├── WELCOME.md                                         # First-read onboarding doc (vault use guide + author batch-replace)
├── README.md, README.ko.md, CHANGELOG.md, VERSION     # Deployment notes (English / Korean), release history, version
├── .claude/rules/    → symlink                       # 9 shared rules (frontmatter, wikilink, etc.) — canonical in 90. Settings/94. Agent Settings/claude/rules/
├── .claude/commands/ → symlink                       # 8 slash commands (connect/merge/develop/share/inbox/lint/query/status) — canonical in …/claude/commands/
├── .agents/skills/   → symlink                       # 8 skill routers for Codex, Antigravity, Gemini CLI, Cursor … — canonical in …/agents/skills/
├── .gemini/settings.json                             # Makes Gemini CLI read AGENTS.md (real file, source copy in …/local-files/)
│
├── 00. Inbox/{01-09 subfolders}/                     # Capture
├── 10. CMDS Process/                                 # Connect → Merge → Develop → Share
├── 20. Literature Notes/                             # 외부 지식 내재화
├── 30. Permanent Notes/                              # Evergreen content
├── 40. Docs/                                         # Technical documentation
├── 50. Assets/                                       # Reusable resources
├── 60. Collections/                                  # People, Meetings, Preferences
├── 70. Outputs/                                      # Final deliverables
├── 80. References/                                   # Reference materials
├── 90. Settings/
│   ├── 91. Skills/                                    # 15 bundled skills
│   │   ├── gobi-cli/                                  # Gobi CLI skill (sync, space, brain, session)
│   │   ├── gobi-onboarding/                           # First-run setup walkthrough
│   │   └── … 13 more                                  # cmds-onboarding, cmds-maintenance, md-to-pdf, obsidian-mermaid, …
│   ├── 92. Prompts/
│   │   ├── Create Brain Homepage (CBH).md             # Build a custom Brain page on demand
│   │   └── … 6 more prompts and Book/                 # EIC, GDR, DRB, DDO, DBU, RVA · Book/ holds AAV, OTP, PTI, SNS
│   ├── 93. Gobi Settings/                             # Bases, Chats, Logs, Tasks
│   └── 94. Agent Settings/
│       ├── claude/{agents,commands,rules,skills}/     # canonical Claude Code settings (.claude/* link here)
│       ├── agents/skills/<op>/SKILL.md                # canonical skill routers (.agents/skills links here)
│       ├── local-files/                               # source copies of machine-local files (gemini-settings.json)
│       └── setup-agent-links.sh / .ps1                # create / repair the 5 links, copy missing local files
│
└── BRAIN.md, BRAIN.jpg, BRAIN_PROMPT.md              # Gobi Brain identity (sync target)
```

`.gobi/` (settings + sync state) is created by `gobi init` on first run — not shipped. `app/home.html` is created on demand by the CBH prompt — also not shipped.

## What this vault does NOT include

Kept deliberately minimal for class use. The following are **not** copied from the upstream `ai4pkm-vault`:

- The full ai4pkm prompt set (TIU, ARP, …). Only a small part ships here: `orchestrator.yaml`, the EIC, GDR, DRB, DDO, DBU, RVA and CBH prompts in `90. Settings/92. Prompts/`, and four book prompts (AAV, OTP, PTI, SNS) in `90. Settings/92. Prompts/Book/`.
- ai4pkm community workflows (GSA, CPU, CUP, ACQ, ANQ, CUS) — relevant only inside ai4pkm's Gobi space, not class
- `gobi-migration` skill — legacy ai4pkm-vault migration tool, not needed for new student vaults

If you want any of these later, copy them from [ai4pkm-vault](https://github.com/jykim/ai4pkm-vault) by hand.

> Note: `gobi-onboarding` IS included (under `90. Settings/91. Skills/gobi-onboarding/`) but it's a **streamlined class version** of ai4pkm's, not a copy. Voice mode is optional, no BBF/BBG profile-extraction games, anchored to CMDS folder taxonomy and Connect→Merge→Develop→Share vocabulary.

## Agent settings: canonical folder and links

The agent settings live in a normal, visible folder, `90. Settings/94. Agent Settings/`. The dot-folders point at it with **five relative symlinks** (stored in git as symlinks, mode 120000). The four `.claude/` links date from v1.3.0. `.agents/skills` is new in v1.4.0.

| Link | Canonical folder under `90. Settings/94. Agent Settings/` | Who reads it |
|------|-----------------------------------------------------------|--------------|
| `.claude/agents` | `claude/agents/` | Claude Code |
| `.claude/commands` | `claude/commands/` | Claude Code (8 slash commands). The same files are the specs every other agent follows. |
| `.claude/rules` | `claude/rules/` | Claude Code (9 rules, loaded automatically) |
| `.claude/skills` | `claude/skills/` | Claude Code |
| `.agents/skills` | `agents/skills/` | Codex, Antigravity, Gemini CLI, Cursor and other agents that read `.agents/skills` |

One machine-local file sits next to the links: `.gemini/settings.json`. It is a real file, not a link. Its source copy is `90. Settings/94. Agent Settings/local-files/gemini-settings.json`, and the setup script copies it only when `.gemini/settings.json` is missing. An existing file is never overwritten.

**Why.** Obsidian Sync never syncs dot-folders except `.obsidian`. Syncing dot-folders with another tool is risky: `.git` gets corrupted when two machines write to it, secrets in `settings.local.json` / `sessions/` spread to other machines, machine-specific hook paths run on the wrong machine, symlinks get copied as real folders and drift apart, and caches cause churn and JSON merge conflicts. So:

1. Shareable agent config lives in the normal folder and travels through Obsidian Sync or git.
2. Each machine recreates the links (`.claude/*` and `.agents/skills`) once.
3. Machine-local settings (`settings.json`, `settings.local.json`, `sessions/`) stay real files in `.claude/` and are never synced.
4. `.git` moves only through git. If you ever use rsync-like tools, exclude `.git .claude .codex .agents .gemini .smart-env .trash node_modules`.

**Setup.** `git clone` on macOS/Linux restores the links as-is. If you downloaded the ZIP, cloned on Windows, or copied the vault through Obsidian Sync, run once from the vault root:

```bash
bash "90. Settings/94. Agent Settings/setup-agent-links.sh"          # create / repair the 5 links, copy missing local files
bash "90. Settings/94. Agent Settings/setup-agent-links.sh" --check  # change nothing, report problems, exit 1 if any
```

The script is safe to re-run. Correct links are left alone.

**Windows.** Run the PowerShell version from the vault root. It is written for both Windows PowerShell 5.1 and PowerShell 7.

```powershell
powershell -ExecutionPolicy Bypass -File "90. Settings\94. Agent Settings\setup-agent-links.ps1"
powershell -ExecutionPolicy Bypass -File "90. Settings\94. Agent Settings\setup-agent-links.ps1" -Check
```

- **After unzipping a release, always run it.** A ZIP extract, or a clone with `core.symlinks=false`, turns each link into a small text file that holds the target path. Until the script has run, no agent sees the commands or the skills.
- **Symlink first, junction as fallback.** The script tries a relative symbolic link, which needs Developer Mode (Settings → System → For developers) or an elevated shell. Without either it creates a directory junction. Claude Code reads commands through a junction normally (checked on Windows 11 with Claude Code 2.1.323).
- **A junction stores an absolute path.** Run the script again after you move or rename the vault folder.
- **Inside a git clone**, a folder link in place of a tracked link makes `git status` list that path as deleted. The script marks the link paths that git reports as changed `skip-worktree` and says so in one line. Undo with `git update-index --no-skip-worktree -- <path>`.
- Cloning with `git clone -c core.symlinks=true ...` keeps the links only when Windows lets git create symlinks (Developer Mode, or an elevated shell). Run the script with `-Check` afterwards to confirm.

**Other cases.**

- **Obsidian Sync across machines**: dot-folders do not travel, so a second machine receives the vault without `.claude/`, `.agents/` and `.gemini/`. Turn on **"Sync other file types"** first: the setup scripts (`.sh`, `.ps1`) and `local-files/gemini-settings.json` are not Markdown and do not travel without it. Then run the setup script there once, and re-run `chmod +x` on any `.sh` hooks you add (Sync drops the executable bit).
- **Upgrading from v1.3.0**: pull or download the new release and run the setup script once. It adds `.agents/skills` and `.gemini/settings.json` if they are missing and leaves the existing `.claude/` links alone.
- **Upgrading from v1.2.x**: the same script replaces your old `.claude/rules/` and `.claude/commands/` folders with links. The new release already ships the canonical copies, so an old folder that differs from them is kept as `*_backup-<timestamp>` for you to merge. Files are moved into the canonical folder only when that folder is still empty (for example your own `.claude/skills/`).

## Credits

- **CMDS conventions and this kit** — Yohan Koo (CMDSPACE), 구요한. [cmdspace.work](https://cmdspace.work) · GitHub [johnfkoo951](https://github.com/johnfkoo951) ([cmds-system-files](https://github.com/johnfkoo951/cmds-system-files))
- **Gobi integration** — adapted from [ai4pkm-vault](https://github.com/jykim/ai4pkm-vault) by [Jin Kim](https://github.com/jykim)
- **License** — see upstream repos. CMDS rules are MIT-licensed; this vault redistributes them under the same terms.

## Updating

This kit grafts **6 of the mothership's 9 system files**: it includes `CLAUDE.md`, `AGENTS.md`, `CMDS.md`, `🏛 CMDS Guide.md`, `🏛 CMDS Head Quarter.md`, and `DESIGN.md` (added as the 6th public file in v1.2.0). It **excludes** `ANTIGRAVITY.md` (a Gemini-vendor file) and the two Gobi-persona files (`BRAIN.md` / `BRAIN_PROMPT.md`, shipped here only as the Gobi add-on, not as system files).

The system files, rules and commands in this kit are **rewritten for a starter vault**. They are not copies of the upstream files, so do not overwrite them with files from `cmds-system-files`. The upstream versions describe the author's own vault: its paths, tools and workflows.

There are two ways to update:

1. **Take a new release of this kit.** Compare `cat VERSION` with the [latest release](https://github.com/johnfkoo951/cmds-vault/releases/latest), read the Upgrade note in [`CHANGELOG.md`](./CHANGELOG.md), then pull or download the release and run the setup script once.
2. **Bring over a single rule by hand.** If you want an upstream rule that this kit does not carry yet, copy only the text you need into the matching file under `90. Settings/94. Agent Settings/claude/rules/`. Leave out anything tied to the author's machine (absolute paths, private tool names, personal examples).

Open a PR to this repo if you want the class-wide vault to track the change.
