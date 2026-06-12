# Step 0: night-passenger-npc

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/PRD.md` (스토리 — 귀신임을 직접 드러내지 않음)
- `last-station/scripts/interactables/npc.gd`
- `last-station/scenes/npcs/NightPassenger.tscn`
- `last-station/autoload/QuestManager.gd`
- `last-station/autoload/TimeManager.gd`

## 작업

밤 승객 NPC의 퀘스트 트리거 로직을 구현하라.

### NightPassenger 스크립트 보강

`last-station/scripts/interactables/npc.gd`를 상속하는 새 스크립트 작성:

### `last-station/scripts/interactables/night_passenger.gd`

```gdscript
class_name NightPassenger
extends NPC
```

**`interact() -> void` override**
1. 부모의 `interact()` 호출 (대화 시작)
2. `QuestManager.is_quest_active("quest_strawberry_jam")` 가 false이고
   `QuestManager.is_quest_completed("quest_strawberry_jam")` 도 false이면
   → `QuestManager.start_quest("quest_strawberry_jam")` 호출

### NightPassenger.tscn 업데이트

- 스크립트를 `night_passenger.gd`로 교체

### 열차 도착 연출 (간단 버전)

`last-station/scenes/train/Train.tscn`:
```
Train (Node2D)
└── Sprite2D   ← 임시 색상 블록 (Color: #555555)
```

`last-station/scripts/systems/train_arrival.gd`:
- `_ready()` — `TimeManager.phase_changed` 신호 연결
- `NIGHT` 단계 진입 시 `visible = true`, 다른 단계에서 `visible = false`

World.tscn에 Train 추가.

## Acceptance Criteria

```bash
ls last-station/scripts/interactables/night_passenger.gd
grep "quest_strawberry_jam" last-station/scripts/interactables/night_passenger.gd
ls last-station/scenes/train/Train.tscn
grep "phase_changed" last-station/scripts/systems/train_arrival.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/7-emotional-quest/index.json`의 step 0을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "NightPassenger 퀘스트 트리거 구현, Train 씬 생성(밤에만 표시)"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 밤 승객이 귀신임을 코드 주석이나 변수명으로 드러내지 마라 (`is_ghost` 같은 변수명 금지).
- 열차 이동 애니메이션을 이 step에서 구현하지 마라.
