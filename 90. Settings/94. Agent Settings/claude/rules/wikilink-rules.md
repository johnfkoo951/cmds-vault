# Obsidian Wikilink Rules + File Reference Convention

## Decision Tree — When to Use Which Reference Form

볼트 안에서 다른 파일을 가리킬 때 **3가지 표기** 중 하나를 고른다. 잘못 쓰면 (a) 깨진 링크, (b) Inbox 에 빈 파일 자동 생성, (c) 에이전트가 컨텍스트로 못 가져감 같은 문제가 생긴다.

| 상황 | 표기 | 예시 |
|------|------|------|
| **Vault 내부 파일** 일반 참조 (default) | `[[wikilink]]` | `[[🏛 CMDS Head Quarter]]`, `[[🏛 CMDS Guide]]` |
| **Claude Code 가 세션 시작 때 자동 로드해야 할** 핵심 파일 | `@` import | `@CMDS.md`, `@docs/canonical.md` |
| **Vault 외부 경로** (`~/DEV/…`, `~/.claude/skills/…` 등) | 백틱 코드 | `` `~/DEV/my-project/index.html` `` |
| 외부 URL · 라이브 사이트 | 그대로 | `https://example.com` |
| 코드 식별자 · 명령어 | 백틱 코드 | `` `parseConfig` ``, `` `npm run build` `` |

**Default 는 `[[wikilink]]`**. `@` import 와 백틱은 명확한 이유가 있을 때만 쓴다.

---

## 1. `[[wikilink]]` — Default for Vault-Internal References

### Syntax

| Pattern | Usage |
|---------|-------|
| `[[Note Name]]` | Basic link |
| `[[Note Name\|Display Text]]` | Aliased link |
| `[[Note Name#Heading]]` | Link to heading |
| `[[Note Name#^block-id]]` | Link to block |
| `![[Note Name]]` | Embed file |
| `![[image.png]]` | Embed image |

### Rules

1. **Always use wikilinks `[[]]`** for internal references, NOT markdown links
2. **Wikilinks in YAML must be quoted**: `"[[link]]"` not bare `[[link]]`
3. **Array fields** (`author:`, `attendees:`, `aliases:`): Use array format with quoted wikilinks
4. **Emoji prefixes are PART of the filename — never strip them**. Files with 📜/📚/🏛/🏷/📎/📦/🔖/📈/🎹/📘 prefixes require the exact emoji in the wikilink. If you write `[[CMDS Guide]]` instead of `[[🏛 CMDS Guide]]`, Obsidian treats it as a missing link and **auto-creates an empty placeholder file in `00. Inbox/`** when clicked. This pollutes the inbox with orphan files.
5. **Verify before linking**: Before writing a wikilink to a file with an emoji prefix, use Glob/Bash to confirm the exact filename including the prefix. Never guess.
6. **Use aliases for cleaner display**: If the visible text shouldn't show the emoji, use the aliased form: `[[📜 Long Report Title|Display Text]]` — the link still resolves correctly because the target before `|` is exact.

### Examples in This Vault

- `[[🏛 CMDS Head Quarter]]` — Main hub
- `[[📚 620 Generative AI]]` — CMDS category
- `[[Jane Doe]]` — People note (no prefix)
- `[[🏷 Meeting Notes]]` — Index page
- `[[📜 Long Report Title - With a Subtitle|Short Title]]` — Aliased link with emoji-prefixed target

### Anti-Pattern (DO NOT)

```markdown
❌ [[Long Report Title]]                          # Missing 📜 prefix → creates empty file in Inbox
❌ [[CMDS Head Quarter]]                          # Missing 🏛 prefix → creates empty file
❌ [[620 Generative AI]]                          # Missing 📚 prefix → creates empty file
```

```markdown
✅ [[📜 Long Report Title - With a Subtitle]]
✅ [[🏛 CMDS Head Quarter]]
✅ [[📚 620 Generative AI]]
```

---

## 2. `@` Import — When Claude Code Must Auto-Load the File

`@path/to/file.md` 는 Claude Code 의 **import directive** 다. wikilink 와 기능이 다르다.

- `[[wikilink]]` = Obsidian 의 *navigation hyperlink* (사람이 클릭해서 이동). 에이전트도 보지만 자동 로드는 되지 않는다.
- `@path/to/file.md` = Claude Code 의 *context import* (파일 본문이 컨텍스트에 자동 삽입). 사람에겐 plain text 다.
- **이 킷의 `@` import 줄은 `CLAUDE.md` 에만 있고, 그 파일은 Claude Code 만 읽는다.** Antigravity 는 Claude 식 `@path` 를 인라인하지 않는다. Gemini CLI 도 `CLAUDE.md` 는 읽지 않는다 (기본은 `GEMINI.md` 이고, 이 킷은 `.gemini/settings.json` 으로 `AGENTS.md` 를 읽게 한다). 그래서 다른 하네스에서는 해당 파일을 직접 읽는다 ([[AGENTS]] 의 "Rule files — read before you write").

### When to Use

다음 중 하나라도 해당하면 `@` import 를 쓴다.

1. **세션 시작 시 반드시 같이 로드되어야** 의미 있는 파일 (예: `CLAUDE.md` 가 `@.claude/rules/indentation-rules.md` 를 import 한다. 이 규칙 없이는 인덴테이션 실수가 난다)
2. **프로젝트 README/entry point** 가 작업 시 같이 읽혀야 할 정본을 명시할 때 (예: 프로젝트 README 가 `@docs/canonical.md` 를 import)
3. **Cascade 가 필요한 규칙** (CLAUDE.md → rules → sub-rules)

### When NOT to Use

- 단순 navigation 목적 (클릭해서 이동만 하면 되는 경우) → `[[wikilink]]`
- 너무 많이 import 하면 컨텍스트 낭비다. **꼭 자동 로드돼야 의미 있는 것만** 넣는다
- 운영 디테일·시나리오·아카이브는 보통 import 대상이 아니다 (필요할 때 에이전트가 따로 읽는다)

### Path Syntax

- **Vault root 기준 상대경로**: `@CLAUDE.md`, `@.claude/rules/wikilink-rules.md`
- **현재 파일 위치 기준 상대경로**: `@./neighbor.md`, `@../parent-folder/file.md`
- **같은 폴더 내**: 파일명만으로 된다 (`@plan.md`)
- **하위 폴더**: 폴더 경로 포함 (`@docs/canonical.md`)

### Pairing Pattern: `@` import + `[[wikilink]]`

`CLAUDE.md` 가 쓰는 표준 패턴이다. *자동 로드* 와 *navigation* 을 함께 채운다.

```markdown
> - @CMDS.md → [[CMDS]] - System philosophy & context
> - [[AGENTS]] - Other AI agents guide (자동 로드 불필요 → wikilink 만)
```

`@` 는 Claude Code 자동 로드, `[[]]` 는 사람이 클릭해서 이동.

### Anti-Pattern

```markdown
❌ @[[CLAUDE.md]]                # @ + wikilink 혼용 — 둘 다 깨짐
❌ @"CLAUDE.md"                  # 따옴표 불필요
❌ @/absolute/path/to/file.md    # 절대경로는 동작은 하나 portable 하지 않음
❌ 모든 관련 파일을 @ import     # 컨텍스트 낭비 — 핵심 정본만 import
```

---

## 3. 백틱 코드 — Vault 외부 경로 · 코드 식별자

다음은 wikilink 대상이 아니므로 **백틱 코드**로 적는다.

- Vault 외부 경로: `` `~/DEV/my-project/` ``
- `~/.claude/skills/...` 같은 글로벌 스킬 경로
- 셸 명령어: `` `npm run build` ``
- 코드 심볼: `` `parseConfig` ``, `` `TaskPacket` ``
- 외부 라이브러리·패키지 이름

### Why Not Wikilink?

Vault 외부 파일은 Obsidian 이 resolve 하지 못한다. wikilink 로 쓰면 빈 placeholder 가 생기거나 깨진 링크로 남는다. 반대로 **vault 내부 `.md` 를 백틱으로만 적으면 링크 그래프에 잡히지 않아** 파일을 옮길 때 조용히 죽는다. 내부 파일은 wikilink 로 적는다.

---

## 4. 파일 이동·개명·삭제 → 의존 파일 갱신 (Dependency Update) ⚠️

**정본은 [[90. Settings/94. Agent Settings/claude/rules/file-move-rules|file-move-rules]] 이다.** 이동·개명 전에 그 파일을 읽고 분류·적용·검증 절차를 따른다. 삭제는 의존성 검사를 함께 적용하되 별도의 삭제 권한이 필요하다.

- **basename 이 같다는 이유만으로 모든 wikilink 가 안전한 것은 아니다.** basename-only 링크도 의도한 동일 대상을 유지하는지 확인한다. 경로형 wikilink·임베드·`@` import·활성 백틱/설정 경로·교차 볼트 URI 는 정확 경로와 기준 볼트를 검증한다.
- 이동되는 문서 자체의 상대경로 의존성도 새 위치에서 확인한다. 동명 파일·다른 볼트의 같은 경로·표시 alias 를 대상 정체성과 혼동하지 않는다.
- **활성 참조만 갱신하고 역사 기록·원문·의도된 씨앗(미작성 링크)은 보존한다.** 미확인 항목은 자동 치환하지 않는다.
- **완료 기준은 선언 범위의 잘못된 활성 대상 0건 + 보호 역사·원문 바이트 불변 + 검사 누락·미확인 0건이다.** 옛 문자열은 역사·원문·씨앗·표시 alias 로 남을 수 있다. 검색 총 0건을 요구하지 않는다.

### Checklist (파일 이동·개명 시)
- [ ] 정본 절차를 읽고 원래 → 새 경로 매핑·권한·보호 바이트 기준선 기록
- [ ] 선언한 범위에서 active/history/raw/seed/unresolved 를 구역별로 분류 (동명·상대경로·닷폴더·URI 포함)
- [ ] 새 대상 확인 후 허용된 active 참조만 갱신, alias·heading·block·임베드 표식 유지
- [ ] active 대상의 정확성·보호 해시·전체 검사 목록 대조, 옛 이름이 남은 이유와 잔여 기록

---

## Quick Reference Card

```
Vault 내부 .md → [[wikilink]]              (default)
   ↓ 단, Claude Code 가 자동 로드해야 한다면
Vault 내부 .md → @path/to/file.md          (Claude Code context import)

Vault 외부 / 코드 / 명령어 → `백틱`        (no wikilink possible)
URL / 라이브 사이트 → 그대로               (https://...)
```

---

## 5. `%%...%%` 주석 = 에이전트에게 주는 프롬프트 (Agent Directive Comments)

사용자가 노트 본문에 남기는 `%%...%%` Obsidian 주석은 기본적으로 **AI 에이전트에게 주는 프롬프트**다 (예: `%%이거 검증 필요함%%`, `%%내 노트들 연결할 것%%`). 다만 노트에 남겨 두려고 쓴 메모도 같은 문법을 쓰므로, 처리하기 전에 아래 세 가지 중 무엇인지 먼저 가른다.

### 세 가지 주석

| 종류 | 무엇인가 | 판별 단서 | 처리 |
|---|---|---|---|
| **프롬프트** (기본값) | 에이전트에게 무언가를 해 달라는 요청 | 요청이나 청유 (`~할 것`, `~하자`, `~해 줘`, `확인`, `검증`, `찾아`, `정리`, `연결`), 확인을 바라는 물음표, 템플릿의 `%%agent: ...%%` | 이행하고 주석을 결과로 교체 |
| **노트 주석** | 사용자가 자신이나 나중의 독자를 위해 남긴 기록 | 요청이 아니라 관찰, 감상, 사실, 상태를 적은 말 (`%%발표자가 여기서 농담함%%`, `%%이 문단은 개인 메모라 공유하지 않음%%`) | 그대로 보존 |
| **기능성 주석** | 태그나 값만 숨긴 것 | 문장 없이 태그나 데이터만 있다 (`%% #project #draft %%`), Mermaid 블록 안의 `%%` 줄 | 그대로 보존 |

### Rule

1. **노트를 처리(정리·포맷·갱신)할 때 `%%...%%` 를 발견하면 먼저 위 표로 종류를 가른다.** 판별 기준은 "에이전트에게 무언가를 하라는 말인가"다. 동사가 들어 있다는 것만으로 프롬프트로 보지 않는다.
2. **프롬프트는 이행한 뒤 주석을 결과물로 교체한다** (지시문을 남겨두지 않는다). 이행 내용은 본문에 자연스럽게 녹이고, 검증류는 `검증:` 접두로 결과를 밝힌다.
3. **노트 주석과 기능성 주석은 한 글자도 바꾸지 않고 그 자리에 둔다.**
4. **애매하면 지우지 않는다.** 할 수 있는 확인은 하되 주석은 남기고, 결과를 주석 바로 아래에 덧붙인 뒤 보고에서 어느 쪽인지 사용자에게 묻는다.
5. **이행할 수 없는 프롬프트**는 주석을 보존하고 무엇이 막혔는지 사용자에게 보고한다.
6. 작업 보고에는 이행한 프롬프트, 보존한 노트 주석, 판단을 보류한 주석을 나눠 적는다.

### Examples

- `%%이거 검증 필요함%%` → 프롬프트. 사실 확인 후 `- 검증: ...` 부연으로 교체
- `%%내 노트들 연결할 것%%` → 프롬프트. 볼트 검색 후 관련 노트 wikilink 블록으로 교체
- `%%이 용어랑 출처 확인하자%%` → 프롬프트. 용어와 출처를 확인해 `검증 (용어)`, `검증 (출처)` 줄로 교체
- `%%발표자가 여기서 농담함%%` → 노트 주석. 보존
- `%% #project #draft %%` → 기능성 주석. 보존 (숨은 태그)

---

## 6. Cross-Vault 상호참조 표준 (마더십 ↔ 위성 볼트)

Obsidian wikilink 는 볼트 경계를 넘지 못한다. 볼트 간 참조는 **advanced-uri 마크다운 링크**가 표준이고 `obsidian://open` 은 폴백이다. 위성 볼트를 쓰지 않으면 이 절은 건너뛴다.

### Frontmatter 필드 — 방향별로 이름이 다르다

| 방향 | 필드 | 값 형식 |
|------|------|---------|
| 마더십 노트 → 위성(위키) 페이지 | `wikiVaultRelated:` | 마크다운 링크 배열 (아래 형식) |
| 위성(위키) 페이지 → 마더십 노트 | `mainVaultRelated:` | 같은 형식, `vault=` 만 반대 |

### 표준 형식 (advanced-uri)

```yaml
# 마더십 노트 (이 볼트)
wikiVaultRelated:
  - "[LLM Wiki: Example Concept](obsidian://advanced-uri?vault=CMDS_LLM_Wiki&filepath=20.%20Wiki%2F21.%20Concepts%2FExample%20Concept.md)"
```

```yaml
# 위성 볼트 쪽 (역방향)
mainVaultRelated:
  - "[Mothership: Example Note](obsidian://advanced-uri?vault=<your-vault-name>&filepath=30.%20Permanent%20Notes%2FExample%20Note.md)"
```

작성 규칙:

1. **액션 이름은 `advanced-uri` 와 `adv-uri` 둘 다 쓸 수 있다.** 판정 기준은 대상 볼트와 파일이 실제로 있는지다. `obsidian://` 콜론 뒤에 공백을 두지 않는다.
2. **`filepath=` 는 볼트 루트 기준 전체 경로 + `.md` 확장자**이고 URL 인코딩한다 (공백 `%20`, `/` 는 `%2F`). 공백과 슬래시는 반드시 인코딩한다.
3. **링크 라벨은 `{볼트 별칭}: {페이지명}`** — `LLM Wiki: X` / `Mothership: X`.
4. **쓰기 전에 대상 파일이 실제로 있는지 확인한다.** 없는 filepath 는 조용히 죽는 링크가 된다.
5. **본문 산문에서는** 텍스트 참조 `→ LLM Wiki: {page}` 도 쓸 수 있다 (가벼운 언급용). 클릭해서 열어야 하는 참조는 마크다운 링크 형식으로 쓴다.
6. **`vault=` 는 링크를 여는 기기에 등록된 볼트 이름이다.** 기기마다 볼트 이름이 다르면 그 기기의 이름을 쓴다.

### 폴백 — Advanced URI 플러그인이 대상 볼트에 없을 때

advanced-uri 는 **대상 볼트에 Advanced URI 커뮤니티 플러그인(`obsidian-advanced-uri`)이 설치·활성화**되어 있어야 동작한다. 이 스타터는 커뮤니티 플러그인을 넣어 배포하지 않으므로, 설치하기 전이거나 대상 볼트의 `.obsidian/plugins/obsidian-advanced-uri/` 를 확인할 수 없으면 플러그인이 필요 없는 기본형을 쓴다.

```yaml
wikiVaultRelated:
  - "[LLM Wiki: Example Concept](obsidian://open?vault=CMDS_LLM_Wiki&file=20.%20Wiki%2F21.%20Concepts%2FExample%20Concept)"
```

폴백 형식의 차이: 액션 `open`, 파라미터 `file=`, `.md` 확장자는 선택이다.

### Anti-Pattern

```yaml
❌ "[X](obsidian: //advanced-uri?...)"        # 콜론 뒤 공백 — 프로토콜 인식 실패
❌ "[[LLM Wiki 페이지]]"                       # wikilink 는 볼트 경계를 못 넘음 → Inbox 에 빈 파일 생성
❌ filepath=20. Wiki/21. Concepts/X.md        # 미인코딩 공백·슬래시 — 파라미터 파싱 깨짐
```
