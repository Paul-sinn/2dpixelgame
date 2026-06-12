# Step 0: building-base

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/PRD.md`
- `last-station/autoload/GameState.gd`
- `last-station/scripts/interactables/interactable_base.gd`

## 작업

수리 가능한 건물의 기반 스크립트를 작성하라.

### `last-station/scripts/interactables/repairable_building.gd`

```gdscript
class_name RepairableBuilding
extends InteractableBase
```

**변수**
- `building_id: String` — `GameState.repaired_buildings` 딕셔너리 키와 일치 (export)
- `repair_cost_strawberry: int = 5` — 수리 비용(딸기 수) (export)

**`_ready()`**
- `GameState.repaired_buildings.get(building_id, false)` 로 초기 상태 반영
- 수리됐으면 `_set_repaired_visual()` 호출

**`interact() -> void`**
- 이미 수리됐으면: 힌트 대화 표시 (`"이미 수리된 곳입니다."`)
- 수리 안 됐으면:
  - `GameState.strawberry_count >= repair_cost_strawberry` 확인
  - 재료 부족: 힌트 대화 (`"딸기가 {N}개 필요합니다."`)
  - 재료 충족: `repair()` 호출

**`repair() -> void`**
- `GameState.strawberry_count -= repair_cost_strawberry`
- `GameState.repaired_buildings[building_id] = true`
- `_set_repaired_visual()` 호출
- `repaired` 신호 발행

**`signal repaired(building_id: String)`**
**`_set_repaired_visual() -> void`** — 스텁 (하위 씬에서 override)

## Acceptance Criteria

```bash
ls last-station/scripts/interactables/repairable_building.gd
grep "class_name RepairableBuilding" last-station/scripts/interactables/repairable_building.gd
grep "signal repaired" last-station/scripts/interactables/repairable_building.gd
grep "repair_cost_strawberry" last-station/scripts/interactables/repairable_building.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/8-station-repair/index.json`의 step 0을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "RepairableBuilding 클래스 생성 — InteractableBase 상속, repair() 로직, repaired 신호"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 수리 비용으로 딸기 외 다른 아이템을 MVP에서 추가하지 마라.
- 수리 애니메이션을 이 step에서 구현하지 마라.
