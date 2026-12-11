---
template-source: https://github.com/johnfkoo951/cmds-vault
template-author: "[[구요한]]"
---

# cmds-vault

[🇬🇧 English](./README.md) · **🇰🇷 한국어**

> [CMDS 컨벤션](https://system.cmdspace.work)으로 돌아가는 수업용 Obsidian 볼트입니다. [Gobi Desktop](https://gobi.app) 연동이 들어 있습니다. 클론해서 Obsidian 으로 열고 바로 쓰기 시작하면 됩니다.

> **템플릿 버전**: `1.4.0` (2026-12-12 공개). 지금 쓰는 버전은 `cat VERSION` 또는 영어 [`README.md`](./README.md) frontmatter 의 `template-version` 으로 확인합니다. 변경 내역은 [`CHANGELOG.md`](./CHANGELOG.md)에 있습니다. 버전의 기준은 이 저장소의 git 태그입니다.

## 이 볼트는 무엇인가

이 볼트는 두 가지를 **접붙인(graft)** 것입니다.

- **바탕**: Yohan Koo (CMDSPACE)의 [cmds-system-files](https://github.com/johnfkoo951/cmds-system-files). 시스템 파일 6개(`CLAUDE.md`, `AGENTS.md`, `CMDS.md`, `🏛 CMDS Guide.md`, `🏛 CMDS Head Quarter.md`, `DESIGN.md`)와 공유 규칙 9개(`.claude/rules/`), 슬래시 커맨드 8개(`.claude/commands/`)가 CMDS PKM 운영 모델을 정합니다. 원자적 노트, frontmatter 표준, 4단계 파이프라인(Connect → Merge → Develop → Share), 위키링크 규율이 여기에 들어 있습니다.
- **덧붙인 것**: 볼트를 Gobi Brain 으로 등록하기 위한 최소한의 Gobi 식별 파일(`BRAIN.md`, `BRAIN.jpg`, `BRAIN_PROMPT.md`). Gobi 를 움직이는 스킬과 프롬프트는 `90. Settings/91. Skills/` 와 `90. Settings/92. Prompts/` 에 있습니다. `.gobi/` 런타임 폴더는 **넣지 않았습니다**. `gobi init` 을 처음 돌릴 때 만들어집니다.

번호 폴더(`00. Inbox/` … `90. Settings/`)는 `cmds-system-files/rules/directory-structure.md` 에 맞춰 `.gitkeep` 과 함께 미리 만들어 두었습니다. 따로 준비할 것은 없습니다.

작업 8개는 Claude Code 에만 묶여 있지 않습니다. Codex, Antigravity, Gemini CLI, Cursor 같은 다른 에이전트도 `AGENTS.md` 와 `.agents/skills/` 를 거쳐 같은 명세를 씁니다. [내 에이전트로 쓰기](#내-에이전트로-쓰기)를 보세요.

## 빠른 시작

### 1. 클론해서 열기

```bash
git clone https://github.com/johnfkoo951/cmds-vault.git ~/Documents/cmds-vault
```

Obsidian 에서 **Open folder as vault** 로 `~/Documents/cmds-vault` 를 엽니다.

ZIP 으로 받았거나 Windows 를 쓴다면 에이전트를 켜기 전에 설정 스크립트를 한 번 돌립니다. 이 경우에는 폴더 링크가 일반 텍스트 파일로 들어올 수 있기 때문입니다. [에이전트 설정](#에이전트-설정-정본-폴더와-링크)을 보세요.

### 2. [[WELCOME]] 부터 읽기

개인화하기 전에 Obsidian 에서 `WELCOME.md` 를 엽니다. 다음을 안내합니다.

- 시스템 파일 6개(CLAUDE / AGENTS / CMDS / 🏛 CMDS Guide / 🏛 HQ / DESIGN)와 각각의 쓰임. 이 파일들의 `author: "[[구요한]]"` 은 원저자 표기이니 바꾸지 않습니다.
- `[[Me]]` placeholder 를 **사용자 범위에서만**(내 노트, BRAIN.md, 템플릿) 자기 이름으로 일괄 치환하는 방법. 시스템 파일의 저자 표기는 원저자 그대로 둡니다.
- 5분짜리 첫 Connect → Merge → Develop → Share 한 바퀴
- 슬래시 커맨드가 있는 곳

WELCOME 문서가 "처음 읽을 문서"의 정본입니다. 이 README 는 배포 안내만 다룹니다.

### 3. Brain 개인화

- `BRAIN.jpg` 를 자기 사진이나 아이콘으로 바꿉니다(정사각형, 512×512 이상, JPG/PNG 를 `BRAIN.jpg` 로 이름 변경).
- `BRAIN.md` 에 이름, 관심사, 고정할 노트를 채웁니다.
- `BRAIN_PROMPT.md` 에 Gobi Space 채팅에서 Brain 이 답할 때의 말투를 정합니다.

### 4. Gobi 연결

[Gobi Desktop](https://gobi.app)(또는 [CLI](https://github.com/gobi-ai/gobi-cli)만)을 설치하고 아래 네 명령을 **순서대로** 실행합니다.

```bash
cd ~/Documents/cmds-vault

gobi init           # 로그인, 볼트 생성 또는 선택 → vaultSlug 가 든 .gobi/settings.yaml 생성
gobi space warp     # 게시할 Gobi space 선택 → selectedSpaceSlug 추가

# Gobi 가 동기화할 파일 지정 (한 번만)
mkdir -p .gobi && cat > .gobi/syncfiles <<'EOF'
/BRAIN.jpg
/BRAIN.md
/BRAIN_PROMPT.md
EOF

gobi sync           # BRAIN.{md,jpg}, BRAIN_PROMPT.md 첫 업로드
```

저장소에는 `.gobi/` 가 **없습니다**. `gobi init` 이 자동 생성된 `vaultSlug`(예: `brave-path-zr962w`)와 함께 깨끗하게 만듭니다. 이 값은 손으로 고치지 않습니다.

`gobi sync` 뒤에는 `https://gobispace.com/@<your-vault-slug>` 에 Brain 페이지가 나타납니다.

문제 해결과 이어 하기까지 포함한 전체 첫 실행 흐름은 **Gobi Onboarding** 스킬을 따릅니다.
- `90. Settings/91. Skills/gobi-onboarding/SKILL.md`

방문자가 Brain 페이지에서 보는 화면을 바꾸려면 **Create Brain Homepage (CBH)** 프롬프트를 실행합니다.
- `90. Settings/92. Prompts/Create Brain Homepage (CBH).md`

CBH 는 `app/home.html` 을 새로 만듭니다. 실행한 뒤 `BRAIN.md` frontmatter 에 `homepage: "[[app/home.html]]"` 을, `.gobi/syncfiles` 에 `/app/home.html` 을 더하고 다시 동기화합니다.

### 5. 쓰기 시작

- 하루의 조각 → `00. Inbox/01. Daily Notes/`
- 웹 클리핑 → `00. Inbox/02. Clippings/`
- AI 에이전트 산출물 → `00. Inbox/03. AI Agent/`
- 정제한 노트 → `30. Permanent Notes/` (Connect → Merge → Develop 을 거친 뒤)

전체 탐색은 Obsidian 에서 `[[🏛 CMDS Head Quarter]]` 를 참고합니다.

## 내 에이전트로 쓰기

작업 8개(connect, merge, develop, share, inbox, lint, query, status)의 명세는 `90. Settings/94. Agent Settings/claude/commands/<op>.md` 한 곳에만 있습니다. Claude Code 는 이 파일을 슬래시 커맨드로 실행합니다. 다른 에이전트는 `AGENTS.md` 와 `.agents/skills/<op>/SKILL.md` 의 스킬 라우터를 거쳐 같은 명세에 닿습니다. 라우터에는 단계가 없습니다. 에이전트를 명세로 보내는 일만 합니다.

| 에이전트 | 스스로 읽는 것 | 작업을 부르는 법 | 처음 한 번 할 일 |
|----------|----------------|------------------|------------------|
| **Claude Code** | `CLAUDE.md`, `.claude/rules/` 의 규칙 9개, `.claude/commands/` 의 커맨드 8개. `CLAUDE.md` 가 있으면 `AGENTS.md` 는 읽지 않고, `.agents/skills` 도 읽지 않습니다. | `/connect` | macOS / Linux 에서 `git clone` 으로 받았다면 없습니다. |
| **Codex** | `AGENTS.md` 와 `.agents/skills/` 의 스킬. Codex 는 기본으로 `AGENTS.md` 의 앞 32 KiB 까지만 읽습니다. 이 킷은 그 파일을 20,000바이트 아래로 유지합니다. | `$connect` 또는 자연어. 작업은 스킬로 들어 있습니다. 킷에 Codex 용 슬래시 커맨드는 없고 `/status` 는 Codex 내장 세션 상태이므로, 볼트 현황은 `$status` 로 부릅니다. | 따로 없습니다. Codex 가 폴더를 처음 열 때 신뢰 여부를 묻습니다. 스킬은 신뢰와 관계없이 발견되고, 킷에는 `.codex/` 설정이 없습니다. |
| **Antigravity** (IDE, `agy` CLI) | 루트 `AGENTS.md`(파일당 24,000바이트까지)와 `.agents/skills/` 의 스킬. Claude 식 `@path` import 가 동작하지 않아서 `AGENTS.md` 가 읽을 규칙 파일을 표로 알려 줍니다. | `/connect` 또는 자연어 | 없습니다. |
| **Gemini CLI** | 기본으로는 `GEMINI.md` 만 읽습니다. 킷에 든 `.gemini/settings.json` 이 `context.fileName` 에 `AGENTS.md` 를 넣어 둡니다. `.agents/skills/` 의 스킬은 폴더를 신뢰한 뒤에 발견됩니다. | 자연어 | 폴더를 신뢰합니다. `.gemini/settings.json` 이 없으면 설정 스크립트를 돌립니다. |
| **Cursor, Windsurf, OpenCode, GitHub Copilot, Amp, goose** | 루트 `AGENTS.md` 와 `.agents/skills/`. | 발견된 스킬로 부르거나, 명세 파일을 읽고 그대로 따르라고 요청합니다. | 없습니다. |

모든 에이전트에 똑같이 적용되는 것:

- **ZIP 으로 받았거나 Windows 인 경우**: 설정 스크립트를 먼저 돌립니다([에이전트 설정](#에이전트-설정-정본-폴더와-링크) 참고). 그 전에는 `.claude/commands` 와 `.agents/skills` 가 일반 텍스트 파일일 수 있고, 그러면 어떤 에이전트에도 커맨드와 스킬이 보이지 않습니다.
- **도구 이름**: 명세는 Claude Code 도구 이름으로 쓰여 있습니다. `AGENTS.md` 의 Tool translation 절이 Codex, Antigravity, Gemini CLI 의 도구로 옮겨 줍니다.
- **규칙**: 규칙 파일을 자동으로 읽는 것은 Claude Code 뿐입니다. 다른 에이전트는 `AGENTS.md` 의 Rule files 절에서 쓰기 전에 읽을 파일을 확인합니다.
- **스킬이 안 보일 때**: 이 킷의 `.agents/skills` 는 symlink 입니다. Codex 는 이 링크를 따라갑니다(Codex CLI 0.172 에서 확인). Antigravity, Gemini CLI, Cursor 등 다른 에이전트가 따라가는지는 확인하지 못했습니다. 스킬이 보이지 않으면 에이전트에게 `90. Settings/94. Agent Settings/claude/commands/<op>.md` 를 읽고 그대로 따르라고 하면 됩니다. 이 경로는 링크가 없어도 항상 유효합니다.

## 구성

```
cmds-vault/
├── CLAUDE.md, AGENTS.md, CMDS.md, 🏛 CMDS Guide.md   # CMDS 시스템 파일 (precedence 1-4)
├── 🏛 CMDS Head Quarter.md, DESIGN.md                 # 탐색 허브 (precedence 5) + 시각 언어 규격 (precedence 6)
├── WELCOME.md                                         # 처음 읽는 온보딩 문서 (볼트 사용법 + 저자 일괄 치환)
├── README.md, README.ko.md, CHANGELOG.md, VERSION     # 배포 안내 (영어 / 한국어), 릴리스 이력, 버전
├── .claude/rules/    → symlink                       # 공유 규칙 9개 (frontmatter, wikilink 등). 정본은 90. Settings/94. Agent Settings/claude/rules/
├── .claude/commands/ → symlink                       # 슬래시 커맨드 8개 (connect/merge/develop/share/inbox/lint/query/status). 정본은 …/claude/commands/
├── .agents/skills/   → symlink                       # Codex, Antigravity, Gemini CLI, Cursor 등을 위한 스킬 라우터 8개. 정본은 …/agents/skills/
├── .gemini/settings.json                             # Gemini CLI 가 AGENTS.md 를 읽게 하는 설정 (실제 파일, 원본은 …/local-files/)
│
├── 00. Inbox/{01-09 하위 폴더}/                      # 수집
├── 10. CMDS Process/                                 # Connect → Merge → Develop → Share
├── 20. Literature Notes/                             # 외부 지식 내재화
├── 30. Permanent Notes/                              # 오래 두고 쓰는 노트
├── 40. Docs/                                         # 기술 문서
├── 50. Assets/                                       # 재사용 자원
├── 60. Collections/                                  # People, Meetings, Preferences
├── 70. Outputs/                                      # 최종 산출물
├── 80. References/                                   # 참조 자료
├── 90. Settings/
│   ├── 91. Skills/                                    # 번들 스킬 15개
│   │   ├── gobi-cli/                                  # Gobi CLI 스킬 (sync, space, brain, session)
│   │   ├── gobi-onboarding/                           # 첫 실행 설정 안내
│   │   └── … 그 밖 13개                               # cmds-onboarding, cmds-maintenance, md-to-pdf, obsidian-mermaid 등
│   ├── 92. Prompts/
│   │   ├── Create Brain Homepage (CBH).md             # 필요할 때 Brain 페이지를 만드는 프롬프트
│   │   └── … 프롬프트 6개와 Book/                     # EIC, GDR, DRB, DDO, DBU, RVA · Book/ 에 AAV, OTP, PTI, SNS
│   ├── 93. Gobi Settings/                             # Bases, Chats, Logs, Tasks
│   └── 94. Agent Settings/
│       ├── claude/{agents,commands,rules,skills}/     # Claude Code 설정의 정본 (.claude/* 가 여기를 가리킴)
│       ├── agents/skills/<op>/SKILL.md                # 스킬 라우터의 정본 (.agents/skills 가 여기를 가리킴)
│       ├── local-files/                               # 기기 로컬 파일의 원본 (gemini-settings.json)
│       └── setup-agent-links.sh / .ps1                # 링크 5개를 만들고 고치며, 없는 로컬 파일을 복사
│
└── BRAIN.md, BRAIN.jpg, BRAIN_PROMPT.md              # Gobi Brain 식별 파일 (동기화 대상)
```

`.gobi/`(설정과 동기화 상태)는 `gobi init` 을 처음 돌릴 때 만들어지며 저장소에 넣지 않았습니다. `app/home.html` 은 CBH 프롬프트가 필요할 때 만들며 이것도 넣지 않았습니다.

## 이 볼트에 넣지 않은 것

수업용으로 일부러 가볍게 유지했습니다. 상위 `ai4pkm-vault` 에서 다음은 **가져오지 않았습니다**.

- ai4pkm 프롬프트 전체(TIU, ARP, …). 여기에는 일부만 들어 있습니다. `orchestrator.yaml`, `90. Settings/92. Prompts/` 의 EIC, GDR, DRB, DDO, DBU, RVA, CBH 프롬프트, 그리고 `90. Settings/92. Prompts/Book/` 의 책 프롬프트 4개(AAV, OTP, PTI, SNS)입니다.
- ai4pkm 커뮤니티 워크플로(GSA, CPU, CUP, ACQ, ANQ, CUS). ai4pkm 의 Gobi space 안에서만 의미가 있고 수업과는 무관합니다.
- `gobi-migration` 스킬. 기존 ai4pkm-vault 를 옮기는 도구라 새 수강생 볼트에는 필요 없습니다.

나중에 필요하면 [ai4pkm-vault](https://github.com/jykim/ai4pkm-vault)에서 손으로 복사합니다.

> 참고: `gobi-onboarding` 은 **들어 있습니다**(`90. Settings/91. Skills/gobi-onboarding/`). 다만 ai4pkm 것을 그대로 옮긴 것이 아니라 **수업용으로 줄인 판**입니다. 음성 모드는 선택이고, BBF/BBG 프로필 추출 게임이 없으며, CMDS 폴더 체계와 Connect→Merge→Develop→Share 용어에 맞춰져 있습니다.

## 에이전트 설정: 정본 폴더와 링크

에이전트 설정은 눈에 보이는 일반 폴더 `90. Settings/94. Agent Settings/` 에 있습니다. 점폴더는 **상대경로 symlink 5개**로 이 폴더를 가리킵니다(git 에는 symlink, mode 120000 으로 저장). `.claude/` 링크 4개는 v1.3.0 부터 있었고, `.agents/skills` 는 v1.4.0 에서 새로 생겼습니다.

| 링크 | 정본 폴더 (`90. Settings/94. Agent Settings/` 아래) | 누가 읽나 |
|------|------------------------------------------------------|-----------|
| `.claude/agents` | `claude/agents/` | Claude Code |
| `.claude/commands` | `claude/commands/` | Claude Code (슬래시 커맨드 8개). 같은 파일이 다른 모든 에이전트가 따르는 명세입니다. |
| `.claude/rules` | `claude/rules/` | Claude Code (규칙 9개, 자동 로드) |
| `.claude/skills` | `claude/skills/` | Claude Code |
| `.agents/skills` | `agents/skills/` | Codex, Antigravity, Gemini CLI, Cursor 등 `.agents/skills` 를 읽는 에이전트 |

링크 옆에 기기 로컬 파일이 하나 있습니다. `.gemini/settings.json` 이고, 링크가 아니라 실제 파일입니다. 원본은 `90. Settings/94. Agent Settings/local-files/gemini-settings.json` 이며, 설정 스크립트는 `.gemini/settings.json` 이 없을 때만 복사합니다. 이미 있는 파일은 덮어쓰지 않습니다.

**이유.** Obsidian Sync 는 `.obsidian` 을 뺀 점폴더를 동기화하지 않습니다. 점폴더를 다른 도구로 동기화하는 것은 위험합니다. 두 기기가 동시에 쓰면 `.git` 이 깨지고, `settings.local.json` 과 `sessions/` 의 비밀 정보가 다른 기기로 퍼지고, 기기 전용 훅 경로가 엉뚱한 기기에서 실행되고, symlink 가 실제 폴더로 복사되어 따로 놀기 시작하고, 캐시 때문에 쓸데없는 변경과 JSON 병합 충돌이 생깁니다. 그래서 이렇게 합니다.

1. 공유할 에이전트 설정은 일반 폴더에 두고 Obsidian Sync 나 git 으로 옮깁니다.
2. 각 기기에서 링크(`.claude/*` 와 `.agents/skills`)를 한 번 다시 만듭니다.
3. 기기 로컬 설정(`settings.json`, `settings.local.json`, `sessions/`)은 `.claude/` 안에 실제 파일로 두고 동기화하지 않습니다.
4. `.git` 은 git 으로만 옮깁니다. rsync 류 도구를 쓴다면 `.git .claude .codex .agents .gemini .smart-env .trash node_modules` 를 제외합니다.

**설정.** macOS / Linux 에서 `git clone` 하면 링크가 그대로 복원됩니다. ZIP 으로 받았거나, Windows 에서 클론했거나, Obsidian Sync 로 볼트를 복사했다면 볼트 루트에서 한 번 실행합니다.

```bash
bash "90. Settings/94. Agent Settings/setup-agent-links.sh"          # 링크 5개를 만들고 고치며, 없는 로컬 파일을 복사
bash "90. Settings/94. Agent Settings/setup-agent-links.sh" --check  # 아무것도 바꾸지 않고 문제를 보고, 문제가 있으면 exit 1
```

여러 번 돌려도 안전합니다. 올바른 링크는 그대로 둡니다.

**Windows.** 볼트 루트에서 PowerShell 판을 실행합니다. Windows PowerShell 5.1 과 PowerShell 7 양쪽에 맞춰 작성했습니다.

```powershell
powershell -ExecutionPolicy Bypass -File "90. Settings\94. Agent Settings\setup-agent-links.ps1"
powershell -ExecutionPolicy Bypass -File "90. Settings\94. Agent Settings\setup-agent-links.ps1" -Check
```

- **릴리스 ZIP 을 풀었다면 반드시 실행합니다.** ZIP 을 풀거나 `core.symlinks=false` 로 클론하면 링크마다 대상 경로가 적힌 작은 텍스트 파일이 됩니다. 스크립트를 돌리기 전에는 어떤 에이전트에도 커맨드와 스킬이 보이지 않습니다.
- **symlink 를 먼저 시도하고, 안 되면 junction 을 씁니다.** 스크립트는 상대경로 symlink 를 먼저 시도합니다. 여기에는 개발자 모드(설정 → 시스템 → 개발자용)나 관리자 권한 셸이 필요합니다. 둘 다 없으면 디렉터리 junction 을 만듭니다. Claude Code 는 junction 폴더의 커맨드를 정상으로 읽습니다(Windows 11, Claude Code 2.1.323 에서 확인).
- **junction 은 절대경로를 저장합니다.** 볼트 폴더를 옮기거나 이름을 바꾼 뒤에는 스크립트를 다시 돌립니다.
- **git 클론 안에서는** 추적 중인 링크 자리에 폴더 링크가 들어가면 `git status` 가 그 경로를 삭제로 표시합니다. 스크립트는 git 이 바뀐 것으로 보는 링크 경로에 `skip-worktree` 를 걸고 한 줄로 알립니다. 되돌리려면 `git update-index --no-skip-worktree -- <path>` 를 씁니다.
- `git clone -c core.symlinks=true ...` 로 클론하면 링크가 유지됩니다. 단, Windows 가 git 에 symlink 생성을 허용할 때(개발자 모드 또는 관리자 권한 셸)에만 그렇습니다. 클론한 뒤 `-Check` 로 확인합니다.

**그 밖의 경우.**

- **여러 기기에서 Obsidian Sync 를 쓸 때**: 점폴더는 넘어가지 않으므로 두 번째 기기는 `.claude/`, `.agents/`, `.gemini/` 없이 볼트를 받습니다. 먼저 **"Sync other file types"** 를 켭니다. 설정 스크립트(`.sh`, `.ps1`)와 `local-files/gemini-settings.json` 은 Markdown 이 아니라서 이 설정 없이는 넘어오지 않습니다. 그다음 그 기기에서 설정 스크립트를 한 번 돌리고, `.sh` 훅을 추가했다면 `chmod +x` 를 다시 실행합니다(Sync 가 실행 권한을 떨어뜨립니다).
- **v1.3.0 에서 올릴 때**: 새 릴리스를 pull 하거나 내려받고 설정 스크립트를 한 번 돌립니다. `.agents/skills` 와 `.gemini/settings.json` 이 없으면 추가하고, 기존 `.claude/` 링크는 건드리지 않습니다.
- **v1.2.x 에서 올릴 때**: 같은 스크립트가 예전 `.claude/rules/` 와 `.claude/commands/` 폴더를 링크로 바꿉니다. 새 릴리스에 정본이 이미 들어 있으므로, 정본과 내용이 다른 예전 폴더는 `*_backup-<timestamp>` 로 남겨 두니 직접 합치면 됩니다. 파일을 정본 폴더로 옮기는 것은 정본 폴더가 아직 비어 있을 때뿐입니다(예: 직접 만든 `.claude/skills/`).

## 크레딧

- **CMDS 컨벤션과 이 킷**: Yohan Koo (CMDSPACE), 구요한. [cmdspace.work](https://cmdspace.work) · GitHub [johnfkoo951](https://github.com/johnfkoo951) ([cmds-system-files](https://github.com/johnfkoo951/cmds-system-files))
- **Gobi 연동**: [Jin Kim](https://github.com/jykim)의 [ai4pkm-vault](https://github.com/jykim/ai4pkm-vault)를 바탕으로 고쳐 썼습니다.
- **라이선스**: 상위 저장소를 참고합니다. CMDS 규칙은 MIT 라이선스이며 이 볼트는 같은 조건으로 재배포합니다.

## 업데이트

이 킷은 **마더십의 시스템 파일 9개 가운데 6개**를 접붙였습니다. `CLAUDE.md`, `AGENTS.md`, `CMDS.md`, `🏛 CMDS Guide.md`, `🏛 CMDS Head Quarter.md`, `DESIGN.md`(v1.2.0 에서 여섯 번째 공개 파일로 추가)가 들어 있습니다. `ANTIGRAVITY.md`(Gemini 벤더 전용 파일)와 Gobi 페르소나 파일 2개(`BRAIN.md` / `BRAIN_PROMPT.md`. 여기서는 시스템 파일이 아니라 Gobi 덧붙임으로만 들어 있음)는 **빠져 있습니다**.

이 킷의 시스템 파일, 규칙, 커맨드는 **스타터 볼트용으로 다시 쓴 본문**입니다. 상위 파일의 사본이 아니므로 `cmds-system-files` 의 파일로 덮어쓰지 않습니다. 상위 판은 저자 본인의 볼트(경로, 도구, 작업 방식)를 기준으로 쓰여 있습니다.

업데이트하는 방법은 두 가지입니다.

1. **이 킷의 새 릴리스를 받습니다.** `cat VERSION` 을 [최신 릴리스](https://github.com/johnfkoo951/cmds-vault/releases/latest)와 비교하고, [`CHANGELOG.md`](./CHANGELOG.md)의 Upgrade 안내를 읽은 뒤, 릴리스를 pull 하거나 내려받고 설정 스크립트를 한 번 돌립니다.
2. **필요한 규칙 하나만 손으로 옮깁니다.** 이 킷에 아직 없는 상위 규칙이 필요하면, 필요한 본문만 `90. Settings/94. Agent Settings/claude/rules/` 의 해당 파일에 옮겨 적습니다. 저자의 기기에 묶인 것(절대경로, 개인 도구 이름, 개인 사례)은 빼고 옮깁니다.

수업 전체가 쓰는 볼트에 그 변경을 반영하고 싶다면 이 저장소에 PR 을 열어 주세요.
