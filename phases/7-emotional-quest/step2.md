# Step 2: village-hint-dialogues

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/PRD.md` (스토리: 마을 노인의 아들 = 밤 승객)
- `last-station/data/dialogues/old_man.json`
- `last-station/autoload/QuestManager.gd`

## 작업

퀘스트 진행 단계에 따라 마을 노인의 대사가 바뀌도록 구현하라.

### 대화 JSON 추가

`last-station/data/dialogues/old_man_after_quest.json`:
```json
{
  "npc_id": "old_man_after_quest",
  "name": "마을 노인",
  "lines": [
    { "text": "딸기잼... 오래된 기억이구먼." },
    { "text": "내 아들이 어릴 적에 유난히 좋아했지. 기차 탈 때마다 들고 가곤 했어." },
    { "text": "...역을 고쳐줘서 고마워. 언젠가 돌아올 것 같은 느낌이 드네." }
  ]
}
```

`last-station/data/dialogues/night_passenger_01_thanks.json`:
```json
{
  "npc_id": "night_passenger_01_thanks",
  "name": "낯선 승객",
  "lines": [
    { "text": "...감사해요." },
    { "text": "이걸 받으면, 이제 편히 갈 수 있을 것 같아요." },
    { "text": "아버지한테... 잘 있다고 전해줄 수 있나요?" }
  ]
}
```

### NPC 대화 분기 로직

`npc.gd`의 `interact()` 수정:

대화 ID를 고정값이 아닌 상황에 따라 선택:
```gdscript
func _get_dialogue_id() -> String:
    # 하위 클래스에서 override 가능
    return npc_id
```

`OldMan.tscn`에 연결된 스크립트 (또는 npc.gd 수정):
- `quest_strawberry_jam`이 완료됐으면 → `old_man_after_quest` 대화 사용
- 그 외 → `old_man` 대화 사용

## Acceptance Criteria

```bash
ls last-station/data/dialogues/old_man_after_quest.json
ls last-station/data/dialogues/night_passenger_01_thanks.json
grep "아버지" last-station/data/dialogues/night_passenger_01_thanks.json
grep "_get_dialogue_id" last-station/scripts/interactables/npc.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/7-emotional-quest/index.json`의 step 2를 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "퀘스트 완료 후 분기 대화 구현 — old_man_after_quest, night_passenger_01_thanks, _get_dialogue_id 분기"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 밤 승객이 아들임을 직접 명시하지 마라. 플레이어가 스스로 연결하도록 암시만.
- 대화 분기를 GDScript 조건문으로 하드코딩하지 마라. `_get_dialogue_id()`를 통해 유연하게.
