# Step 1: quest-strawberry-jam

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `last-station/data/quests/quest_strawberry_jam.json`
- `last-station/autoload/QuestManager.gd`
- `last-station/scripts/systems/crop.gd`
- `last-station/autoload/GameState.gd`

## 작업

딸기잼 퀘스트의 완료 조건 연결 로직을 구현하라.

### GameState.gd 수정

변수 추가:
- `strawberry_jam_count: int = 0`

### crop.gd 수정 — 수확 시 퀘스트 업데이트

`harvest()` 함수에서 수확 성공 시:
```gdscript
QuestManager.update_quest("quest_strawberry_jam", "strawberry", 1)
```

### 딸기잼 제작 인터랙션

`last-station/scenes/world/JamStation.tscn` (간단한 오브젝트):
```
JamStation (InteractableBase / Area2D)
├── Sprite2D   ← 임시 색상 (Color: #D4956A)
└── CollisionShape2D
```

`last-station/scripts/interactables/jam_station.gd`:
- `interact()` — `GameState.strawberry_count >= 3` 이면:
  - `strawberry_count -= 3`
  - `strawberry_jam_count += 1`
  - `QuestManager.update_quest("quest_strawberry_jam", "strawberry_jam", 1)`
- 조건 미충족 시 힌트 대화 출력: `DialogueManager.start_dialogue("hint_need_strawberry")`

`last-station/data/dialogues/hint_need_strawberry.json`:
```json
{
  "npc_id": "hint_need_strawberry",
  "name": "",
  "lines": [{ "text": "딸기가 3개 필요합니다." }]
}
```

World.tscn에 JamStation 추가.

## Acceptance Criteria

```bash
ls last-station/scenes/world/JamStation.tscn
grep "update_quest" last-station/scripts/interactables/jam_station.gd
grep "strawberry_jam" last-station/autoload/GameState.gd
ls last-station/data/dialogues/hint_need_strawberry.json
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/7-emotional-quest/index.json`의 step 1을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "딸기잼 제작 로직 — JamStation 씬, 딸기 3개→잼 변환, 퀘스트 업데이트 연결"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 잼 만들기 UI 미니게임을 추가하지 마라. E키 단순 상호작용만.
- 딸기 수 확인 없이 바로 잼을 주지 마라.
