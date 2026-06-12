# Step 2: load-game

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `last-station/autoload/SaveManager.gd`
- `last-station/autoload/GameState.gd`
- `last-station/scenes/world/World.tscn`
- `last-station/scripts/player/player_controller.gd`

## 작업

게임 시작 시 저장 데이터를 불러오는 로직을 완성하라.

### World.tscn 또는 main 스크립트 수정

World 씬이 로드될 때 저장 데이터 불러오기:

```gdscript
func _ready() -> void:
    if SaveManager.has_save():
        SaveManager.load_game()
        # 플레이어 위치 복원
        $Player.global_position = GameState.player_position
    else:
        # 새 게임 기본값 적용
        GameState.current_day = 1
        # TimeManager는 이미 MORNING으로 초기화됨
```

### 불러오기 후 상태 복원 체크리스트

`load_game()`에서 반드시 복원해야 할 것들:
- `GameState.current_day`
- `GameState.player_position`
- `GameState.repaired_buildings`
- `GameState.strawberry_count`
- `GameState.strawberry_jam_count`
- `TimeManager.current_phase` (문자열 → enum 변환)
- `QuestManager.active_quests`
- `QuestManager.completed_quests`

TimeManager 문자열 → enum 변환 함수 (`SaveManager.gd`에 추가):
```gdscript
func _string_to_phase(s: String) -> TimeManager.Phase:
    match s:
        "morning": return TimeManager.Phase.MORNING
        "afternoon": return TimeManager.Phase.AFTERNOON
        "evening": return TimeManager.Phase.EVENING
        "night": return TimeManager.Phase.NIGHT
    return TimeManager.Phase.MORNING
```

### 건물 수리 상태 시각 복원

각 건물 씬의 `_ready()`에서 이미 `GameState.repaired_buildings`를 읽도록 구현됐어야 한다 (Phase 8 step 0에서 구현). 이를 확인하고 누락됐으면 보완하라.

## Acceptance Criteria

```bash
grep "has_save" last-station/scenes/world/World.tscn
grep "load_game" last-station/autoload/SaveManager.gd
grep "_string_to_phase" last-station/autoload/SaveManager.gd
grep "player_position" last-station/autoload/SaveManager.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. save() → 게임 재시작 → load_game() 시 모든 상태가 복원되는지 코드 경로를 추적한다.
3. `phases/9-save-load/index.json`의 step 2를 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "게임 시작 시 세이브 로드 — 위치/날짜/퀘스트/건물 복원, _string_to_phase 변환"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 저장 파일이 없을 때 에러를 발생시키지 마라. `has_save()` 체크 후 분기.
- 저장 데이터 버전 관리 시스템을 이 step에서 추가하지 마라 (MVP 범위 외).
