# Step 2: dialogue-json-data

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/PRD.md` (스토리 방향 확인)
- `last-station/autoload/DialogueManager.gd`
- `last-station/data/dialogues/old_man.json` (step 2-3에서 생성한 샘플)

## 작업

스토리에 맞는 대화 JSON 파일들을 작성하라. 아직 귀신임을 직접 언급하지 않는다.

### `last-station/data/dialogues/old_man.json` (업데이트)

마을 노인. 아들에 대한 힌트를 자연스럽게 포함한다:
```json
{
  "npc_id": "old_man",
  "name": "마을 노인",
  "lines": [
    { "text": "어서오게. 이 역에 사람이 오는 건 정말 오랜만이구먼." },
    { "text": "내 아들이 어릴 때 이 역에서 기차를 많이 탔지... 이제는 소식도 없어." },
    { "text": "역을 고쳐준다니, 고맙네. 혹시 딸기 좋아하나? 온실에서 키운 것들인데." }
  ]
}
```

### `last-station/data/dialogues/night_passenger_01.json`

밤 승객. 정체를 드러내지 않는 자연스러운 대사:
```json
{
  "npc_id": "night_passenger_01",
  "name": "낯선 승객",
  "lines": [
    { "text": "...이 역에 사람이 있을 줄 몰랐어요." },
    { "text": "잠깐 들렀어요. 오래 있을 순 없어서." },
    { "text": "한 가지 부탁이 있어요. 딸기잼... 혹시 구할 수 있을까요? 어릴 때 아버지가 만들어줬거든요." }
  ]
}
```

### `last-station/data/npcs/npc_definitions.json`

NPC 기본 정보 인덱스:
```json
{
  "npcs": [
    { "id": "old_man", "name": "마을 노인", "location": "village", "night_only": false },
    { "id": "night_passenger_01", "name": "낯선 승객", "location": "station", "night_only": true }
  ]
}
```

## Acceptance Criteria

```bash
ls last-station/data/dialogues/old_man.json
ls last-station/data/dialogues/night_passenger_01.json
ls last-station/data/npcs/npc_definitions.json
grep "딸기잼" last-station/data/dialogues/night_passenger_01.json
grep "아들" last-station/data/dialogues/old_man.json
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. JSON 형식이 올바른지 확인한다 (파싱 가능한지).
3. `phases/4-npc-dialogue/index.json`의 step 2를 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "대화 JSON 작성 — old_man(아들 힌트), night_passenger_01(딸기잼 요청), npc_definitions.json"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 밤 승객이 귀신임을 직접 언급하지 마라. 분위기와 힌트로만.
- 대화 텍스트를 GDScript에 넣지 마라.
