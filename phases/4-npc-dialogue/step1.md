# Step 1: npc-scene

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `last-station/scripts/interactables/npc.gd`
- `last-station/scenes/player/Player.tscn`

## 작업

두 개의 NPC 씬을 생성하라.

### `last-station/scenes/npcs/OldMan.tscn` (마을 노인 — 낮 NPC)

씬 트리:
```
OldMan (NPC / Area2D)
├── Sprite2D          ← 임시 색상 사각형 (Color: #8B5E3C 갈색)
└── CollisionShape2D  ← RectangleShape2D (12×16)
```

exported 변수 값:
- `npc_id = "old_man"`
- `display_name = "마을 노인"`
- `is_night_only = false`

### `last-station/scenes/npcs/NightPassenger.tscn` (밤 승객 — 밤 NPC)

씬 트리:
```
NightPassenger (NPC / Area2D)
├── Sprite2D          ← 임시 색상 사각형 (Color: #C8A8E9 연보라, UI_GUIDE 밤 강조색)
└── CollisionShape2D  ← RectangleShape2D (12×16)
```

exported 변수 값:
- `npc_id = "night_passenger_01"`
- `display_name = "낯선 승객"`
- `is_night_only = true`

### World.tscn 수정

두 NPC를 World.tscn에 인스턴스로 추가하고 적당한 위치에 배치하라.

## Acceptance Criteria

```bash
ls last-station/scenes/npcs/OldMan.tscn
ls last-station/scenes/npcs/NightPassenger.tscn
grep "old_man" last-station/scenes/npcs/OldMan.tscn
grep "is_night_only" last-station/scenes/npcs/NightPassenger.tscn
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/4-npc-dialogue/index.json`의 step 1을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "OldMan.tscn, NightPassenger.tscn 생성 및 World.tscn에 배치"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 실제 스프라이트 이미지 없이 Sprite2D texture를 참조하지 마라. 색상만 설정.
- NPC를 CharacterBody2D로 만들지 마라. NPC 클래스가 Area2D를 상속한다.
