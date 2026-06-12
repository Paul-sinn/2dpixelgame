# Step 1: quest-manager

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `last-station/autoload/QuestManager.gd`
- `last-station/autoload/GameState.gd`
- `last-station/data/quests/quest_strawberry_jam.json`

## 작업

`QuestManager.gd`에 실제 퀘스트 로직을 구현하라.

### 구현 내용

**`start_quest(quest_id: String) -> void`**
- `data/quests/{quest_id}.json` 로드
- `active_quests[quest_id]` 에 저장 (현재 step 인덱스 0으로 초기화)
- `quest_started` 신호 발행

**`update_quest(quest_id: String, item_id: String, count: int) -> void`**
- 해당 퀘스트의 현재 step 조건과 비교
- `required_item`과 `required_count`가 충족되면 다음 step으로 이동
- 모든 step 완료 시 `complete_quest()` 호출

**`complete_quest(quest_id: String) -> void`**
- `completed_quests`에 추가, `active_quests`에서 제거
- `quest_completed` 신호 발행

**`is_quest_active(quest_id: String) -> bool`**
**`is_quest_completed(quest_id: String) -> bool`**

**`_load_quest(quest_id: String) -> Dictionary`**
- `res://data/quests/{quest_id}.json` 로드 후 Dictionary 반환

## Acceptance Criteria

```bash
grep "start_quest" last-station/autoload/QuestManager.gd
grep "update_quest" last-station/autoload/QuestManager.gd
grep "complete_quest" last-station/autoload/QuestManager.gd
grep "FileAccess" last-station/autoload/QuestManager.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/5-quest/index.json`의 step 1을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "QuestManager 구현 — JSON 로드, start/update/complete, quest_started/completed 신호"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 퀘스트 조건을 GDScript에 하드코딩하지 마라. JSON 데이터로 비교한다.
- `QuestManager`에서 `DialogueManager`를 직접 호출하지 마라. 신호로 통신한다.
