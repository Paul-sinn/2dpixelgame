# Step 0: time-manager

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/ARCHITECTURE.md`
- `/docs/ADR.md`
- `last-station/autoload/TimeManager.gd`
- `last-station/autoload/GameState.gd`

## 작업

`TimeManager.gd`에 실제 시간 진행 로직을 구현하라.

### 시간 단계 규칙 (ADR-006 기준)
- 4단계: `MORNING → AFTERNOON → EVENING → NIGHT`
- NIGHT 이후 advance_phase() 호출 시: 다음 날 MORNING으로 전환
- 각 단계는 실제 시간 기준 `120초` 지속 (테스트 편의상 조정 가능하도록 변수로)

### 구현 내용

**변수 추가**
- `phase_duration: float = 120.0` — 단계당 초 (조절 가능)
- `_timer: float = 0.0` — 경과 시간 누적

**`_process(delta: float)` 구현**
- `_timer += delta`
- `_timer >= phase_duration` 이면 `advance_phase()` 호출 후 `_timer = 0.0`

**`advance_phase() -> void` 구현**
- `NIGHT`에서 다음으로 넘어가면 `GameState.current_day += 1`, `day_changed` 신호 발행
- `current_phase`를 다음 단계로 전환
- `phase_changed` 신호 발행

**`get_phase_name() -> String` 추가**
- 현재 단계를 한국어 문자열로 반환 (`"아침"`, `"오후"`, `"저녁"`, `"밤"`)

## Acceptance Criteria

```bash
grep "_process" last-station/autoload/TimeManager.gd
grep "phase_changed" last-station/autoload/TimeManager.gd
grep "advance_phase" last-station/autoload/TimeManager.gd
grep "day_changed" last-station/autoload/TimeManager.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. NIGHT → MORNING 전환 시 day가 증가하는 로직이 있는지 확인한다.
3. `phases/3-day-night/index.json`의 step 0을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "TimeManager 구현 — 4단계 자동 전환(120s), phase_changed/day_changed 신호"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 실수형 시간(예: 14.5시) 변수를 추가하지 마라. 단계(enum)만 사용한다 (ADR-006).
- `TimeManager`에서 다른 Autoload를 직접 호출하지 마라. `GameState.current_day` 수정은 예외적으로 허용하되, 다른 Autoload 메서드 호출은 금지.
