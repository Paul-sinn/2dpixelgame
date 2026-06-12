# Step 2: farming-interaction

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `last-station/scripts/systems/crop.gd`
- `last-station/scenes/world/Crop.tscn`
- `last-station/scenes/world/World.tscn`

## 작업

월드에 농작물을 배치하고 플레이어가 E키로 물주기/수확할 수 있도록 연결하라.

### World.tscn 수정

`Crop` 씬을 World.tscn에 인스턴스로 3개 추가하라. 위치는 역 근처 온실 영역(임시 좌표).

### HUD에 딸기 카운터 추가

`last-station/scenes/ui/HUD.tscn` (없으면 생성):

씬 트리:
```
HUD (CanvasLayer)
└── TopBar (Panel)
    ├── DayLabel (Label)        ← "Day 1 · 아침"
    └── StrawberryLabel (Label) ← "🍓 0"  (임시, 실제 픽셀 아이콘 나중에 교체)
```

`last-station/scripts/ui/hud.gd`:
- `_ready()` — `TimeManager.phase_changed` / `day_changed` 신호 연결
- `GameState` 변수 읽어서 레이블 업데이트

World.tscn에 HUD 인스턴스 추가.

## Acceptance Criteria

```bash
grep "Crop" last-station/scenes/world/World.tscn
ls last-station/scenes/ui/HUD.tscn
grep "StrawberryLabel" last-station/scenes/ui/HUD.tscn
grep "DayLabel" last-station/scripts/ui/hud.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/6-farming/index.json`의 step 2를 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "Crop 3개 배치, HUD(Day/딸기 카운터) 생성 및 World.tscn 추가"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 인벤토리 슬롯 UI를 만들지 마라. 딸기 카운터 숫자 표시만.
- HUD에 minimap이나 체력바를 추가하지 마라 (MVP 범위 외).
