# Step 0: quest-data-schema

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/PRD.md`
- `/docs/ADR.md`
- `last-station/autoload/QuestManager.gd`

## 작업

퀘스트 JSON 스키마를 정의하고 첫 퀘스트 데이터를 작성하라.

### 퀘스트 JSON 형식

`data/quests/{quest_id}.json`:
```json
{
  "id": "quest_strawberry_jam",
  "title": "딸기잼을 구해라",
  "description": "낯선 승객이 딸기잼을 원한다.",
  "giver_npc": "night_passenger_01",
  "steps": [
    { "step_id": "grow_strawberry", "description": "딸기를 재배한다", "required_item": "strawberry", "required_count": 3 },
    { "step_id": "make_jam", "description": "딸기잼을 만든다", "required_item": "strawberry_jam", "required_count": 1 }
  ],
  "reward": { "type": "story_unlock", "value": "old_man_hint_2" },
  "triggers_dialogue": "night_passenger_01_thanks"
}
```

### `last-station/data/quests/quest_strawberry_jam.json`

위 형식으로 첫 감성 퀘스트 데이터 파일을 작성하라.

### `last-station/data/items/items.json`

아이템 정의:
```json
{
  "items": [
    { "id": "strawberry", "name": "딸기", "type": "crop" },
    { "id": "strawberry_jam", "name": "딸기잼", "type": "processed" }
  ]
}
```

## Acceptance Criteria

```bash
ls last-station/data/quests/quest_strawberry_jam.json
ls last-station/data/items/items.json
grep "quest_strawberry_jam" last-station/data/quests/quest_strawberry_jam.json
grep "strawberry_jam" last-station/data/items/items.json
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. JSON 형식이 올바른지 확인한다.
3. `phases/5-quest/index.json`의 step 0을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "퀘스트 JSON 스키마 정의, quest_strawberry_jam.json 및 items.json 작성"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 퀘스트 조건 로직을 JSON에 함수로 넣지 마라. 데이터(아이템 ID, 수량)만 기술한다.
- 인벤토리 시스템을 이 step에서 설계하지 마라 (MVP 범위 외).
