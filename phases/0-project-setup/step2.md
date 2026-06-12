# Step 2: autoload-skeletons

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/ARCHITECTURE.md`
- `/docs/ADR.md`
- `last-station/project.godot` (step 1에서 생성한 파일)

## 작업

5개의 Autoload GDScript 파일을 생성하라. 각 파일은 스켈레톤(뼈대)만 작성한다. 구체적인 로직은 이후 phase에서 채운다.

### `last-station/autoload/GameState.gd`

전역 게임 변수를 보관하는 싱글톤.

포함할 변수:
- `current_day: int` — 현재 날짜 (1부터 시작)
- `player_position: Vector2` — 저장용 플레이어 위치
- `repaired_buildings: Dictionary` — 수리된 건물 상태 `{"greenhouse": false, "cafe": false, "guest_room": false}`

### `last-station/autoload/TimeManager.gd`

낮/밤 시간 단계를 관리하는 싱글톤.

포함할 내용:
- `enum Phase { MORNING, AFTERNOON, EVENING, NIGHT }`
- `current_phase: Phase` — 현재 시간 단계
- `signal phase_changed(new_phase: Phase)` — 단계 변경 신호
- `signal day_changed(new_day: int)` — 날짜 변경 신호
- `advance_phase()` 함수 스텁 (실제 로직은 phase 3에서 구현)

### `last-station/autoload/QuestManager.gd`

퀘스트 상태를 관리하는 싱글톤.

포함할 내용:
- `active_quests: Dictionary` — 진행 중 퀘스트 `{quest_id: {...}}`
- `completed_quests: Array[String]` — 완료된 퀘스트 ID 목록
- `signal quest_started(quest_id: String)`
- `signal quest_completed(quest_id: String)`
- `start_quest(quest_id: String) -> void` 스텁
- `complete_quest(quest_id: String) -> void` 스텁

### `last-station/autoload/DialogueManager.gd`

대화 데이터 로드 및 대화 박스 제어 싱글톤.

포함할 내용:
- `signal dialogue_started(npc_id: String)`
- `signal dialogue_ended(npc_id: String)`
- `start_dialogue(npc_id: String) -> void` 스텁 (JSON 로드 + 대화 박스 표시)
- `next_line() -> void` 스텁
- `_load_dialogue(npc_id: String) -> Array` 스텁

### `last-station/autoload/SaveManager.gd`

`user://save.json` 저장/불러오기 싱글톤.

포함할 내용:
- `SAVE_PATH: String = "user://save.json"` 상수
- `save() -> void` 스텁
- `load_game() -> void` 스텁
- `has_save() -> bool` 스텁

모든 파일에 GDScript 타입 힌트를 사용하고, 각 함수/변수에 한 줄 주석을 달아라 (초보자 가독성).

## Acceptance Criteria

```bash
# 5개 파일 존재 확인
ls last-station/autoload/

# 각 파일에 핵심 키워드가 있는지 확인
grep "signal phase_changed" last-station/autoload/TimeManager.gd
grep "start_dialogue" last-station/autoload/DialogueManager.gd
grep "SAVE_PATH" last-station/autoload/SaveManager.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. 각 파일이 `extends Node`로 시작하는지 확인한다.
3. `phases/0-project-setup/index.json`의 step 2를 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "5개 Autoload 스켈레톤 생성: GameState, TimeManager, QuestManager, DialogueManager, SaveManager"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 실제 로직을 구현하지 마라. 스텁(pass 또는 빈 return)만 작성한다.
- Autoload끼리 서로 직접 호출하지 마라. 신호(Signal)로만 통신한다.
- `_process()` 또는 `_physics_process()`에 로직을 넣지 마라 (이 step에서는).
