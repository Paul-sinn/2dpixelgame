# Step 0: crop-data

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/PRD.md`
- `last-station/data/items/items.json`
- `last-station/autoload/TimeManager.gd`

## 작업

농작물 데이터를 정의하라.

### `last-station/data/items/crops.json`

```json
{
  "crops": [
    {
      "id": "strawberry",
      "name": "딸기",
      "growth_days": 3,
      "stages": ["씨앗", "새싹", "꽃", "수확 가능"],
      "harvest_item": "strawberry",
      "harvest_count": 3,
      "needs_water_per_day": true
    }
  ]
}
```

`growth_days: 3` — 3일(낮/밤 사이클 3회) 후 수확 가능.
`needs_water_per_day: true` — 매일 물을 줘야 다음 단계로 성장.

## Acceptance Criteria

```bash
ls last-station/data/items/crops.json
grep "strawberry" last-station/data/items/crops.json
grep "growth_days" last-station/data/items/crops.json
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. JSON 형식이 올바른지 확인한다.
3. `phases/6-farming/index.json`의 step 0을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "crops.json 작성 — 딸기(3일 성장, 물 필요, 3개 수확)"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 인벤토리 시스템을 이 step에서 설계하지 마라. 수확물은 GameState의 간단한 카운터로 관리한다.
- 다른 작물을 추가하지 마라. MVP는 딸기 하나만.
