# Step 1: player-controller

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/ARCHITECTURE.md`
- `last-station/project.godot` (입력 맵 확인)
- `last-station/scenes/player/Player.tscn`
- `last-station/scripts/player/player_controller.gd`
- `last-station/autoload/GameState.gd`

## 작업

`last-station/scripts/player/player_controller.gd`에 4방향 이동 로직을 구현하라.

구현해야 할 내용:

**변수**
- `speed: float = 80.0` — 픽셀/초 이동 속도 (320×180 해상도 기준 적절한 값)

**`_physics_process(delta: float)` 구현**
- `Input.get_vector("move_left", "move_right", "move_up", "move_down")`로 방향 입력 받기
- 입력값을 normalize한 뒤 speed 곱해서 velocity 설정
- `move_and_slide()` 호출

**`_process(delta: float)` 구현**
- 매 프레임 `GameState.player_position = global_position` 업데이트

입력 액션 이름은 `project.godot`에 등록된 이름과 정확히 일치해야 한다:
- `move_up`, `move_down`, `move_left`, `move_right`, `interact`

## Acceptance Criteria

```bash
grep "move_and_slide" last-station/scripts/player/player_controller.gd
grep "get_vector" last-station/scripts/player/player_controller.gd
grep "GameState.player_position" last-station/scripts/player/player_controller.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. 코드에 타입 힌트가 있는지 확인한다 (`speed: float`, `delta: float` 등).
3. `phases/1-player-movement/index.json`의 step 1을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "player_controller.gd — 4방향 이동(speed=80), move_and_slide, GameState 위치 동기화"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 대각선 이동 시 속도가 빨라지지 않도록 normalize()를 반드시 사용하라.
- 하드코딩된 키코드(`KEY_W` 등)를 사용하지 마라. 반드시 입력 액션 이름으로 참조한다.
- 애니메이션 방향 전환 로직을 이 step에서 추가하지 마라.
