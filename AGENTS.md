# 프로젝트: Last Station

## 기술 스택
- Engine: Godot 4.6 stable
- Language: GDScript (typed — 변수·반환값 타입 명시)
- View: 2D top-down pixel art, 320×180 기준 해상도 (integer scale)
- Art: Aseprite (16×16 타일, 16×32 플레이어)
- Data: JSON (대화·퀘스트·아이템 정의)
- VCS: Git + GitHub (`Paul-sinn/2dpixelgame`)
- Target: Steam PC (Windows 우선)

## 개발 철학
- MVP 속도 최우선. 1인 개발이므로 외부 의존성과 복잡도를 최소화한다.
- 작동하는 최소 구현을 먼저 만들고, 필요할 때만 확장한다.
- MVP 범위 밖 기능(전투, 멀티, Steam SDK, 업적, 클라우드 저장, 풀 보이스 등)을 미리 구현하지 않는다.
- 초기 언어는 한국어만 지원한다. 다국어/번역 구조는 나중에 확장한다.

## MVP 단계
| Phase | 범위 |
|------|------|
| Phase 1 | 플레이어 상하좌우 이동, 카메라 추적, 픽셀 퍼펙트 렌더링 |
| Phase 2 | E키 상호작용, NPC/오브젝트 대화 박스 |
| Phase 3 | morning/afternoon/evening/night 시간 단계, 밤 열차 도착 이벤트 |
| Phase 4 | 낮 마을 주민 NPC, 밤 역 승객 NPC, JSON 대화 로드 |
| Phase 5 | 퀘스트 수락 → 진행 추적 → 완료 → 보상 |
| Phase 6 | 농사-라이트: 딸기 심기 → 물주기 → 며칠 후 수확 |
| Phase 7 | 첫 감성 퀘스트: 밤 승객의 딸기잼 요청과 마을 노인의 힌트 |
| Phase 8 | 역 시설 수리: 온실 / 카페 / 게스트룸 |
| Phase 9 | 저장/불러오기: 위치, 날짜/시간, 퀘스트, 수리 건물 |

## 아키텍처 규칙
- CRITICAL: 전역 상태는 반드시 `autoload/` 싱글톤에만 둔다. 씬에서 다른 씬을 직접 참조(`get_node("/root/...")`)하지 말 것.
- CRITICAL: NPC 대화·퀘스트 조건을 GDScript에 하드코딩하지 않는다. 반드시 `data/` 폴더의 JSON 파일에서 로드한다.
- CRITICAL: `autoload/` 싱글톤끼리 서로 직접 호출하지 않는다. 신호(Signal)를 통해 통신한다.
- 씬은 `last-station/scenes/` 하위 카테고리 폴더에, 스크립트는 `last-station/scripts/` 하위 카테고리 폴더에 배치한다.
- 상호작용 가능한 오브젝트는 `last-station/scripts/interactables/interactable_base.gd`를 상속한다.
- NPC, 건물, 상호작용 오브젝트는 가능한 한 독립 씬(Scene per Entity)으로 분리한다.
- 런타임 전역 상태는 `GameState`에, 씬 내부 상태는 각 씬 스크립트 로컬 변수에 둔다.
- 저장 파일 경로: `user://save.json` (단일 파일)
- 시간 단계: `morning` / `afternoon` / `evening` / `night` 4단계만 사용한다. 실수형 시간 변수 금지.

## 디렉토리 구조
```text
last-station/
├── scenes/
│   ├── player/          # Player.tscn, 이동·애니메이션
│   ├── world/           # 월드 맵, 타일맵
│   ├── ui/              # DialogueBox.tscn, HUD.tscn
│   ├── npcs/            # NPC 개별 씬
│   ├── train/           # 열차 도착 씬
│   └── buildings/       # 온실, 카페, 게스트룸
├── scripts/
│   ├── player/          # player_controller.gd
│   ├── systems/         # day_night.gd, camera.gd
│   ├── quests/          # quest_data.gd
│   ├── dialogue/        # dialogue_parser.gd
│   ├── save/            # save_data.gd
│   └── interactables/   # interactable_base.gd, npc.gd
├── assets/
│   ├── sprites/
│   ├── tilesets/
│   ├── ui/
│   ├── audio/
│   └── fonts/
├── data/
│   ├── dialogues/       # npc_*.json
│   ├── quests/          # quest_*.json
│   ├── items/           # items.json
│   └── npcs/            # npc_definitions.json
└── autoload/            # project.godot에 등록
```

## Autoload 싱글톤 목록
| 파일 | 역할 |
|------|------|
| `autoload/GameState.gd` | 전역 변수 (현재 날짜, 플레이어 위치/스탯 등) |
| `autoload/TimeManager.gd` | 시간 단계 전진, `day_changed` · `phase_changed` · `night_started` 신호 발행 |
| `autoload/QuestManager.gd` | 퀘스트 수락·진행·완료 상태 관리 |
| `autoload/DialogueManager.gd` | JSON 대화 로드, 대화 박스 제어 |
| `autoload/SaveManager.gd` | `user://save.json` 직렬화/역직렬화 |

## 데이터 흐름
```text
플레이어 E키 입력
  → InteractableBase.interact() 호출
  → DialogueManager.start_dialogue(npc_id) 호출
  → data/dialogues/npc_id.json 로드
  → DialogueBox UI에 텍스트 출력
  → 대화 완료
  → QuestManager.check_trigger(npc_id) 호출
  → 퀘스트 조건 충족 시 GameState 업데이트
  → 매일 밤 종료 시 SaveManager.save() 자동 저장
```

## 저장 스키마
```json
{
  "player": { "position_x": 120, "position_y": 80 },
  "time": { "day": 5, "phase": "morning" },
  "quests": { "quest_strawberry_jam": "completed" },
  "buildings": { "greenhouse": true, "cafe": false, "guest_room": false }
}
```

## UI / 렌더링 규칙
- UI는 게임 세계관을 방해하지 않고, 최소한의 정보만 표시한다.
- 낮과 밤은 색온도와 UI 분위기가 다르게 느껴져야 한다.
- 밤 승객 관련 UI에 직접적인 호러 요소를 넣지 않는다. 분위기로만 암시한다.
- 기본 해상도는 `320×180`, 기본 윈도우 크기는 `1280×720`(4× 스케일), Godot 설정은 `Viewport stretch mode` + `integer scale`을 사용한다.
- 타일 크기는 `16×16`, 플레이어 스프라이트는 `16×32` 기준으로 작업한다.
- 폰트는 한글 지원 픽셀 비트맵 폰트(DotGothic16, NeoDunggeunmo 등)를 사용하고 안티앨리어싱을 비활성화한다.
- 렌더링 기준 폰트 크기는 8~12px 범위로 유지한다.

## UI 컴포넌트 규칙
- `DialogueBox`: 화면 하단 고정, 전체 너비 × 약 25% 높이, 2~3줄 표시, 글자별 타이핑 효과(0.04s/글자), 다음 표시 `▼`.
- 상호작용 힌트: NPC/오브젝트 접근 시 머리 위에 `[E]` 픽셀 아이콘 표시, 범위 밖 이동 시 즉시 숨김, 색상 `#F0C040`.
- HUD: 화면 상단에 현재 날짜, 시간대, 활성 퀘스트 수만 최소 표시. 인벤토리 UI는 Phase 6 이후 추가한다.
- 퀘스트 토스트: 화면 우상단에 2초 표시 후 페이드아웃. 완료 알림은 초록 계열 사용.

## 색상 팔레트
| 용도 | 낮 | 밤 |
|------|------|------|
| 배경 | `#87CEEB` | `#0D1B2A` |
| 타일/틴트 | `#6BAE45` / `#4A7C34` | `#1A2744` |
| UI 패널 | `#F5E6C8` | `#1C1C2E` |
| UI 테두리 | `#8B5E3C` | `#4A4A6A` |
| 주 텍스트 | `#2E1A0E` | `#E8E8F0` |
| 보조 텍스트 | `#6B4423` | `#9090B0` |

## 시맨틱 색상
- 퀘스트 완료: `#5DBB63`
- 퀘스트 실패 / 경고: `#E05C5C`
- 상호작용 힌트 E키: `#F0C040`
- 수리 완료 건물: `#A0D8EF`
- 열차 도착 강조: `#C8A8E9`

## 애니메이션 규칙
- 대화 박스 등장: `slide-up 0.15s`
- 퀘스트 토스트: `fade-in 0.2s → 2s 유지 → fade-out 0.3s`
- 낮/밤 전환: 화면 전체 색온도 틴트 `lerp` 2초
- 그 외 불필요한 트윈/이펙트는 금지한다.

## UI 금지 사항
- 반투명 블러 패널 금지
- 부드러운 곡선 UI(rounded corners) 금지, 픽셀 테두리 사용
- 그라데이션 텍스트 금지
- 이모지 UI 아이콘 금지, 별도 픽셀 아이콘 제작
- 풀스크린 컷신 연출 금지(MVP 범위 외)

## 개발 프로세스
- CRITICAL: 한 step에서 한 모듈만 수정한다. 여러 모듈을 동시에 고치지 말 것.
- 커밋 메시지는 conventional commits 형식: `feat:`, `fix:`, `docs:`, `refactor:`, `chore:`
- 하네스 실행 시 step 완료 후 반드시 `phases/{phase}/index.json`의 해당 step `status`를 업데이트한다.
- 코드 작성 시 GDScript 변수와 반환값 타입을 명시한다.
- JSON 데이터 구조를 바꿀 때는 관련 로더/저장 스키마와 문서를 함께 확인한다.

## 명령어
```bash
# 하네스 실행
python3 scripts/execute.py <phase-dir>          # 순차 실행
python3 scripts/execute.py <phase-dir> --push   # 실행 후 원격 push

# Godot CLI (Godot 설치 후 PATH 설정 필요)
godot --editor
godot --path . --export-debug "Windows Desktop"
godot --path . --headless --script res://scripts/tests/run_tests.gd
```

## 참고 문서
- `docs/PRD.md` — 게임 목표·기능·MVP 범위
- `docs/ARCHITECTURE.md` — 폴더 구조·데이터 흐름·저장 스키마
- `docs/ADR.md` — 기술 선택 근거 (Godot, GDScript, JSON, Autoload 등)
- `docs/UI_GUIDE.md` — 색상 팔레트·해상도·컴포넌트 스펙
