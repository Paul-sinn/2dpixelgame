# Step 0: save-manager

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/ARCHITECTURE.md` (저장 데이터 구조 JSON 스키마 참고)
- `last-station/autoload/SaveManager.gd`
- `last-station/autoload/GameState.gd`
- `last-station/autoload/QuestManager.gd`
- `last-station/autoload/TimeManager.gd`

## 작업

`SaveManager.gd`에 실제 저장/불러오기 로직을 구현하라.

### 저장 데이터 구조 (ARCHITECTURE.md 기준)

```json
{
  "player": { "position_x": 120, "position_y": 80 },
  "time": { "day": 5, "phase": "morning" },
  "quests": { "quest_strawberry_jam": "completed" },
  "buildings": { "greenhouse": true, "cafe": false, "guest_room": false },
  "inventory": { "strawberry": 0, "strawberry_jam": 0 }
}
```

### `save() -> void` 구현

1. 위 구조의 Dictionary 생성
2. `GameState`, `TimeManager`, `QuestManager`에서 값 읽기
3. `FileAccess.open(SAVE_PATH, FileAccess.WRITE)` 로 JSON 저장

phase를 문자열로 변환:
```gdscript
func _phase_to_string(phase: TimeManager.Phase) -> String:
    match phase:
        TimeManager.Phase.MORNING: return "morning"
        TimeManager.Phase.AFTERNOON: return "afternoon"
        TimeManager.Phase.EVENING: return "evening"
        TimeManager.Phase.NIGHT: return "night"
    return "morning"
```

### `load_game() -> void` 구현

1. `has_save()` 확인
2. JSON 파싱
3. `GameState`, `TimeManager`, `QuestManager`에 값 복원

### `has_save() -> bool` 구현

- `FileAccess.file_exists(SAVE_PATH)` 반환

## Acceptance Criteria

```bash
grep "FileAccess" last-station/autoload/SaveManager.gd
grep "SAVE_PATH" last-station/autoload/SaveManager.gd
grep "_phase_to_string" last-station/autoload/SaveManager.gd
grep "has_save" last-station/autoload/SaveManager.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `save()` 후 `load_game()` 시 데이터가 복원되는 로직이 올바른지 코드 리뷰.
3. `phases/9-save-load/index.json`의 step 0을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "SaveManager 구현 — user://save.json, GameState/Time/Quest 직렬화, has_save()"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 저장 파일을 암호화하거나 바이너리로 저장하지 마라. 디버깅을 위해 JSON 텍스트 유지.
- `SaveManager`에서 `DialogueManager`나 `QuestManager`의 내부 구현을 직접 조작하지 마라. public 변수/메서드만 사용.
