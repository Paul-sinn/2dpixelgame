# Step 1: repair-buildings

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `last-station/scripts/interactables/repairable_building.gd`
- `last-station/autoload/GameState.gd`
- `last-station/scenes/world/World.tscn`

## 작업

3개의 수리 가능한 건물 씬을 생성하라.

### 공통 씬 구조

각 건물 씬:
```
{BuildingName} (RepairableBuilding / Area2D)
├── BrokenSprite (Sprite2D)   ← 수리 전 (어두운 색상)
├── RepairedSprite (Sprite2D) ← 수리 후 (밝은 색상), 초기 hidden
└── CollisionShape2D
```

### `last-station/scenes/buildings/Greenhouse.tscn`
- `building_id = "greenhouse"`
- `repair_cost_strawberry = 5`
- BrokenSprite 색상: `#4A4A4A`
- RepairedSprite 색상: `#6BAE45`

### `last-station/scenes/buildings/Cafe.tscn`
- `building_id = "cafe"`
- `repair_cost_strawberry = 8`
- BrokenSprite 색상: `#4A4A4A`
- RepairedSprite 색상: `#D4956A`

### `last-station/scenes/buildings/GuestRoom.tscn`
- `building_id = "guest_room"`
- `repair_cost_strawberry = 10`
- BrokenSprite 색상: `#4A4A4A`
- RepairedSprite 색상: `#A0D8EF`

### 각 씬 스크립트

`_set_repaired_visual()` override:
- `$BrokenSprite.hide()`
- `$RepairedSprite.show()`

### World.tscn 수정

3개 건물을 월드에 배치하라.

## Acceptance Criteria

```bash
ls last-station/scenes/buildings/Greenhouse.tscn
ls last-station/scenes/buildings/Cafe.tscn
ls last-station/scenes/buildings/GuestRoom.tscn
grep "greenhouse" last-station/scenes/buildings/Greenhouse.tscn
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/8-station-repair/index.json`의 step 1을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "Greenhouse/Cafe/GuestRoom 씬 생성 및 World.tscn 배치, 수리 전/후 비주얼 분리"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 건물 내부 씬(실내 맵)을 이 step에서 만들지 마라.
- 수리 비용을 런타임에 변경하는 기능을 추가하지 마라.
