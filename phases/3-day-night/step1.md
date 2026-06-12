# Step 1: day-night-overlay

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/UI_GUIDE.md`
- `last-station/autoload/TimeManager.gd`
- `last-station/scenes/world/World.tscn`

## 작업

시간대에 따라 화면 색조가 바뀌는 오버레이를 구현하라.

### `last-station/scenes/ui/DayNightOverlay.tscn`

씬 트리:
```
DayNightOverlay (CanvasLayer)
└── ColorRect        ← 전체 화면 덮는 반투명 색상 레이어
```

`ColorRect` 설정:
- `anchors_preset = 15` (전체 화면)
- 초기 색상: `Color(0, 0, 0, 0)` (완전 투명)
- `mouse_filter = MOUSE_FILTER_IGNORE`

### `last-station/scripts/systems/day_night_overlay.gd`

`DayNightOverlay.tscn`에 연결할 스크립트.

각 단계별 색상 (UI_GUIDE.md 기준):
- MORNING: `Color(1.0, 0.95, 0.8, 0.0)` — 투명 (밝음)
- AFTERNOON: `Color(1.0, 0.95, 0.8, 0.0)` — 투명
- EVENING: `Color(1.0, 0.6, 0.2, 0.15)` — 주황 틴트
- NIGHT: `Color(0.05, 0.07, 0.15, 0.55)` — 남색 틴트

구현:
- `_ready()`에서 `TimeManager.phase_changed` 신호 연결
- `_on_phase_changed(new_phase)` — `create_tween()`으로 2초 동안 색상 전환

### World.tscn 수정

`DayNightOverlay` 씬을 World.tscn에 인스턴스로 추가하라.

## Acceptance Criteria

```bash
ls last-station/scenes/ui/DayNightOverlay.tscn
ls last-station/scripts/systems/day_night_overlay.gd
grep "phase_changed" last-station/scripts/systems/day_night_overlay.gd
grep "create_tween" last-station/scripts/systems/day_night_overlay.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/3-day-night/index.json`의 step 1을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "DayNightOverlay 구현 — CanvasLayer ColorRect, 4단계 색조 tween 전환, World.tscn에 추가"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- NIGHT 색상 알파값을 0.8 이상으로 설정하지 마라. 너무 어두우면 게임 플레이 불가.
- `position_smoothing`이나 `blur` 효과를 추가하지 마라.
