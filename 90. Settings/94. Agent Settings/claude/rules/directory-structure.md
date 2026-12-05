# Vault Directory Structure

```
00. Inbox/                      # Temporary storage and processing
├── 01. Daily Notes/            # Daily journal (01-1. Planners, 01-2. Weekly Notes)
├── 02. Clippings/              # Web clippings (02-1. Literature Notes)
├── 03. AI Agent/               # Code outputs (PRIMARY) — ships empty; each agent creates its lane folder on first use (file-creation-rules.md)
├── 04. Excalidraw/             # Visual diagrams
├── 05. Canvas/                 # Canvas notes
├── 06. Automation/             # Automation (Make.com, n8n)
├── 07. App Sync/               # External apps (Claude, Antigravity, Bear Notes)
├── 08. Capture/                # Capture landing folder (captures_dir in orchestrator.yaml)
├── 08. Transcripts/            # Raw transcript landing lanes (08-1. Plaud, 08-2. STT, 08-3. Manual)
└── 09. Legacy/                 # Legacy content

10. CMDS Process/               # Connect→Merge→Develop→Share
20. Literature Notes/           # Reading notes (외부 지식 내재화)
30. Permanent Notes/            # Evergreen content (정제된 개인 지식)
40. Docs/                       # Technical documentation (업무 문서/기록)
50. Assets/                     # Reusable resources (재사용 자원)
60. Collections/                # Entity management (People, Meetings, Preferences)
70. Outputs/                    # Final deliverables (최종 산출물)
└── Book/                       # Book project scaffold (outline, chapter template)
80. References/                 # Reference materials (참조 자료)
90. Settings/                   # System settings
├── 91. Skills/                 # Bundled skills (<name>/SKILL.md)
├── 92. Prompts/                # Prompt library
├── 93. Gobi Settings/          # Gobi integration (Bases, Chats, Logs, Tasks)
└── 94. Agent Settings/         # AI agent configs (원본, Obsidian Sync·git 으로 동기화)
    ├── claude/                 # .claude/ 원본 → symlink로 연결
    │   ├── agents/
    │   ├── commands/           # CMDS 작업 명세 8개 (정본)
    │   ├── rules/              # 규칙 파일 9개
    │   └── skills/
    ├── agents/
    │   └── skills/             # .agents/skills 원본 (작업 8개의 얇은 라우터, <op>/SKILL.md)
    ├── local-files/            # 기기 로컬 파일의 원본 (gemini-settings.json)
    ├── setup-agent-links.sh    # 링크·로컬 파일 설정 (macOS·Linux)
    └── setup-agent-links.ps1   # 링크·로컬 파일 설정 (Windows)
```

> `08. Capture/` 와 `08. Transcripts/` 는 번호가 같다. 스타터가 그렇게 배포되며 두 폴더는 서로 다른 용도다.
> 템플릿 폴더는 스타터에 없다. 필요하면 `90. Settings/97. Templates/` 를 만든다 (`95`·`96` 은 `.gitignore` 가 로컬 전용으로 예약해 두었다).

## Symbolic Link: .claude/, .agents/ ↔ 94. Agent Settings/

`.claude/`, `.agents/` 는 숨김 폴더라 Obsidian Sync 대상이 아닙니다.
원본 파일은 `90. Settings/94. Agent Settings/` 아래(`claude/`, `agents/skills/`)에 두고, 점폴더에서 상대경로 symbolic link 5개로 연결합니다. 이 스타터킷은 v1.3.0 부터 이 구조로 배포되고, v1.4.0 에서 `.agents/skills` 링크가 더해졌습니다.

### 왜 이렇게 하나 — 점폴더 동기화 정책
Obsidian Sync 는 `.obsidian` 을 뺀 점폴더(`.claude`, `.codex`, `.agents`, `.gemini`, `.git` 등)를 동기화하지 않는다. 그렇다고 점폴더를 다른 도구로 실시간 동기화하면 아래 사고가 난다.
- `.git` 이 두 머신에서 동시에 바뀌면 저장소가 깨진다.
- `settings.local.json`·`sessions/` 에 든 토큰·개인 기록이 다른 머신으로 퍼진다.
- 훅 스크립트의 머신 전용 경로가 다른 머신에서 그대로 실행된다.
- symlink 가 실제 폴더로 복제되어 두 사본이 따로 놀기 시작한다.
- 캐시 폴더가 계속 바뀌어 충돌과 쓸데없는 전송이 늘고, JSON 설정이 병합 충돌을 일으킨다.

그래서 규칙은 이렇다.
1. **공유할 에이전트 설정은 일반 폴더에 둔다** — `90. Settings/94. Agent Settings/` 아래가 정본이고 Obsidian Sync·git 으로 머신 사이를 오간다.
2. **각 머신에서 점폴더 symlink 를 한 번만 만든다** — 상대경로(`../90. Settings/...`)로 만들어 볼트 경로가 달라도 그대로 동작하게 한다.
3. **머신 전용 설정은 동기화하지 않는다** — `.claude/settings.json`, `.claude/settings.local.json`, `.claude/sessions/`, `.gemini/settings.json` 은 각 머신의 점폴더 안에 실제 파일로 둔다. `.gemini/settings.json` 의 원본은 `90. Settings/94. Agent Settings/local-files/gemini-settings.json` 에 있고, 설정 스크립트가 파일이 없을 때만 복사한다(있으면 건드리지 않는다).
4. **`.git` 은 git 으로만 옮긴다** — Sync·rsync 로 복사하지 않는다.
5. rsync 같은 파일 동기화 도구를 쓸 일이 생기면 `.git .claude .codex .agents .gemini .smart-env .trash node_modules` 를 제외한다.

```
.claude/
├── agents   → symlink → ../90. Settings/94. Agent Settings/claude/agents
├── commands → symlink → ../90. Settings/94. Agent Settings/claude/commands
├── rules    → symlink → ../90. Settings/94. Agent Settings/claude/rules
├── skills   → symlink → ../90. Settings/94. Agent Settings/claude/skills
├── sessions/          (로컬 전용, 링크 안 함)
├── settings.json      (로컬 전용, 링크 안 함)
└── settings.local.json (로컬 전용, 링크 안 함)

.agents/
└── skills   → symlink → ../90. Settings/94. Agent Settings/agents/skills

.gemini/
└── settings.json      (로컬 전용 실제 파일 — Gemini CLI 가 AGENTS.md 를 읽게 한다)
```

- `.claude/commands` 는 Claude Code 의 `/이름` 커맨드가 된다. 작업 8개(connect, merge, develop, share, inbox, lint, query, status)의 행동 명세 정본은 `90. Settings/94. Agent Settings/claude/commands/<op>.md` 하나다.
- `.agents/skills/<op>/SKILL.md` 는 그 명세를 가리키는 얇은 라우터다. Codex, Antigravity, Gemini CLI 등 `.agents/skills` 를 읽는 하네스가 쓴다. Claude Code 는 `.agents/skills` 를 읽지 않는다.
- `.codex/` 폴더는 두지 않는다. 하네스별 호출법과 도구 이름 대응은 [[AGENTS]] 에 있다.

### 새 머신에서 설정
볼트 루트에서 setup 스크립트를 한 번 실행한다. 링크 5개가 이미 맞으면 `ok` 만 출력하고, 풀린 링크(ZIP·Windows·Sync 복사본)는 다시 만든다. 점폴더 안에 실제 폴더가 있으면 정본으로 옮기거나 `*_backup-<시각>` 으로 보존한다. 없는 기기 로컬 파일(`.gemini/settings.json`)은 `local-files/` 에서 복사한다.

```bash
bash "90. Settings/94. Agent Settings/setup-agent-links.sh"          # 링크 생성·복구
bash "90. Settings/94. Agent Settings/setup-agent-links.sh" --check  # 확인만 (아무것도 바꾸지 않고, 문제가 있으면 exit 1)
```

Windows: `powershell -ExecutionPolicy Bypass -File "90. Settings\94. Agent Settings\setup-agent-links.ps1"` (확인만 할 때는 끝에 `-Check`).
- ZIP 을 풀었거나 `core.symlinks=false` 로 clone 하면 폴더 링크가 경로를 담은 텍스트 파일이 된다. 이 상태에서는 커맨드와 스킬이 보이지 않으므로 스크립트를 반드시 한 번 돌린다.
- symlink 에는 개발자 모드(설정 → 시스템 → 개발자용) 또는 관리자 권한이 필요하다. 없으면 스크립트가 디렉터리 junction 으로 대신 연결한다. Claude Code 는 junction 폴더의 커맨드를 정상 인식한다.
- git 작업 트리 안에서 링크를 junction 으로 바꾸면 git 이 그 링크를 삭제된 것으로 본다. 스크립트가 해당 경로에 `git update-index --skip-worktree` 를 걸고 알려 준다.

수동으로 할 때:

```bash
cd "<vault-path>" && [ -d "90. Settings/94. Agent Settings/claude" ] && {
  mkdir -p .claude .agents .gemini
  for d in agents commands rules skills; do
    [ -e ".claude/$d" ] && ! [ -L ".claude/$d" ] && mv ".claude/$d" ".claude/${d}_backup"
    ln -sfn "../90. Settings/94. Agent Settings/claude/$d" ".claude/$d"
  done
  [ -e .agents/skills ] && ! [ -L .agents/skills ] && mv .agents/skills .agents/skills_backup
  ln -sfn "../90. Settings/94. Agent Settings/agents/skills" .agents/skills
  [ -e .gemini/settings.json ] || cp "90. Settings/94. Agent Settings/local-files/gemini-settings.json" .gemini/settings.json
  ls -l .claude .agents
}
```

- `<vault-path>` 자리에 볼트 경로를 큰따옴표 안에 넣는다. 경로가 틀렸거나 볼트 루트가 아니면 블록 전체가 아무 일도 하지 않는다. `cd` 가 실패한 채 뒤 줄이 돌면 지금 있는 폴더의 `.claude`·`.agents` 를 건드리므로 `&&` 와 `{ }` 로 묶었다.
- `ls -l` 에서 줄이 `l` 로 시작하면 symlink 다. `*_backup` 이 생겼으면 내용을 정본에 합친 뒤 정리한다.
- `ln -sfn` 이라 링크가 이미 걸려 있어도 다시 돌릴 수 있다 (`ln -s` 는 기존 링크를 따라가 정본 폴더 안에 끊어진 링크를 만든다).
- 훅(`hooks/`)을 쓰기 시작하면 정본 `claude/hooks/` 를 만들고 같은 방식으로 링크한다. Obsidian Sync 는 실행 권한을 떨어뜨리므로 머신마다 `chmod +x` 가 필요하고, `.sh` 는 Sync 설정의 **"기타 파일 유형(other file types)"** 을 켜야 넘어온다.

## CMDS Categories (100-900)

| Category | Name | Purpose |
|----------|------|---------|
| 📖 100 | Themes | Interests, topics, variables, terminologies |
| 📖 200 | Literature | Concepts, frameworks, theories, reviews |
| 📖 300 | Data | Data management, surveys, databases |
| 📖 400 | Methodologies | Research methods, statistics, ML, codes |
| 📖 500 | Products | Tools (Obsidian, ChatGPT, Claude, etc.) |
| 📖 600 | Specialties | KM, Second Brain, Gen AI, productivity |
| 📖 700 | Creatives | YouTube, SNS, music, digital art |
| 📖 800 | Outputs | PhD, articles, lectures, consulting |
| 📖 900 | Divisions | 9 operational divisions |

## Hierarchy System

- 🏛 — Home/Guide (top level)
- 📖 — 1st level CMDS (100-900 series)
- 📚 — 2nd level CMDS (N01-N99)
- (No icon) — 3rd level (detailed topics)
