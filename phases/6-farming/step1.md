# Step 1: crop-system

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `last-station/data/items/crops.json`
- `last-station/autoload/TimeManager.gd`
- `last-station/autoload/GameState.gd`
- `last-station/scripts/interactables/interactable_base.gd`

## 작업

농작물 씬과 성장 로직을 구현하라.

### `last-station/scenes/world/Crop.tscn`

씬 트리:
```
Crop (InteractableBase / Area2D)
├── Sprite2D     ← 성장 단계별 색상으로 표현 (임시)
└── CollisionShape2D
```

### `last-station/scripts/systems/crop.gd`

`InteractableBase`를 상속.

**변수**
- `crop_id: String = "strawberry"` (export)
- `growth_stage: int = 0` — 0: 씨앗, 1: 새싹, 2: 꽃, 3: 수확 가능
- `is_watered: bool = false` — 오늘 물을 줬는지
- `max_stage: int = 3`

**`_ready()`**
- `TimeManager.day_changed` 신호 연결

**`_on_day_changed(new_day: int)`**
- `is_watered == true` 이면 `growth_stage = min(growth_stage + 1, max_stage)`
- `is_watered = false` 초기화
- `_update_visual()` 호출

**`water() -> void`**
- `is_watered = true`
- 시각적 피드백 (Sprite2D 색상 변경)

**`harvest() -> bool`**
- `growth_stage < max_stage` 이면 `false` 반환
- 수확 가능하면 `GameState`의 strawberry 카운터 증가, `growth_stage = 0`, `return true`

**`interact() -> void` override**
- 물 안 줬으면 `water()` 호출
- 수확 가능하면 `harvest()` 호출

**`_update_visual()`**
- 단계별 Sprite2D 색상:
  - 0(씨앗): `#8B5E3C`
  - 1(새싹): `#4A7C34`
  - 2(꽃): `#FFB3C1`
  - 3(수확): `#E8342A`

GameState에 `strawberry_count: int = 0` 변수가 없다면 추가하라.

## Acceptance Criteria

```bash
ls last-station/scripts/systems/crop.gd
grep "growth_stage" last-station/scripts/systems/crop.gd
grep "day_changed" last-station/scripts/systems/crop.gd
grep "harvest" last-station/scripts/systems/crop.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/6-farming/index.json`의 step 1을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "Crop 시스템 구현 — 4단계 성장, day_changed 연동, water/harvest 인터랙션"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 실제 타이머로 성장시키지 마라. 반드시 `day_changed` 신호로 하루 단위 성장.
- 인벤토리 UI를 이 step에서 만들지 마라. `GameState.strawberry_count` 카운터로만.
