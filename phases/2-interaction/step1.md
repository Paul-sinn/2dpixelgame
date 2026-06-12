# Step 1: e-key-input

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `last-station/project.godot`
- `last-station/scripts/player/player_controller.gd`
- `last-station/scripts/interactables/interactable_base.gd`
- `last-station/scenes/player/Player.tscn`

## 작업

플레이어가 E키를 눌렀을 때 근처 상호작용 오브젝트를 실행하는 로직을 추가하라.

### player_controller.gd 수정

기존 `player_controller.gd`에 아래 내용을 추가하라:

**변수 추가**
- `current_interactable: InteractableBase = null` — 현재 범위 내 상호작용 오브젝트

**`_ready()` 추가**
- Player 씬의 `InteractionArea` 노드를 가져와서 `body_entered`, `body_exited` 신호를 연결
- 아니면 `@onready var interaction_area: Area2D = $InteractionArea` 로 참조

**`_unhandled_input(event: InputEvent)` 추가**
- `event.is_action_pressed("interact")` 체크
- `current_interactable != null` 이면 `current_interactable.interact()` 호출

**InteractionArea 신호 핸들러**
- `_on_interaction_area_area_entered(area: Area2D)` — `area`가 `InteractableBase`이면 `current_interactable`에 할당
- `_on_interaction_area_area_exited(area: Area2D)` — `current_interactable = null`

### Player.tscn 수정

- Player 노드에 `"player"` 그룹 추가 (`groups = ["player"]`)

## Acceptance Criteria

```bash
grep "interact" last-station/scripts/player/player_controller.gd
grep "current_interactable" last-station/scripts/player/player_controller.gd
grep "groups" last-station/scenes/player/Player.tscn
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/2-interaction/index.json`의 step 1을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "E키 상호작용 — player_controller에 InteractionArea 연결, current_interactable 관리, Player 그룹 추가"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- `Input.is_key_pressed(KEY_E)`를 사용하지 마라. 반드시 `Input.is_action_pressed("interact")`를 사용한다.
- `_process()`에서 E키를 폴링하지 마라. `_unhandled_input()`을 사용한다.
