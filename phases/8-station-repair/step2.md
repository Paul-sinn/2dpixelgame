# Step 2: repair-ui

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/UI_GUIDE.md`
- `last-station/scripts/interactables/repairable_building.gd`
- `last-station/scenes/ui/HUD.tscn`
- `last-station/scripts/ui/hud.gd`

## 작업

수리 상태를 HUD에 표시하라.

### HUD.tscn 수정

`TopBar`에 수리된 건물 상태 레이블 추가:
```
TopBar (Panel)
├── DayLabel (Label)
├── StrawberryLabel (Label)
└── RepairStatus (HBoxContainer)
    ├── GreenhouseIcon (Label)  ← "🌿" 또는 "[ ]"
    ├── CafeIcon (Label)        ← "☕" 또는 "[ ]"
    └── GuestRoomIcon (Label)   ← "🛏" 또는 "[ ]"
```

수리됨: 색상 `#A0D8EF` / 미수리: `#4A4A4A`

### hud.gd 수정

`_ready()`에서 각 건물의 `repaired` 신호 연결:
- 수리 신호 수신 시 해당 아이콘 색상 변경

또는 `GameState.repaired_buildings`를 주기적으로 읽어서 업데이트 (1초마다 폴링).

## Acceptance Criteria

```bash
grep "RepairStatus" last-station/scenes/ui/HUD.tscn
grep "repaired" last-station/scripts/ui/hud.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/8-station-repair/index.json`의 step 2를 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "HUD에 건물 수리 상태 표시 — 수리 신호 연결 또는 GameState 폴링"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 수리 진행 바(progress bar)를 추가하지 마라. 즉시 수리 처리.
- 수리 UI 팝업 창을 별도로 만들지 마라. HUD 인디케이터만.
