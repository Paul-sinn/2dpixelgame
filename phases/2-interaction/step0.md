# Step 0: interactable-base

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/ARCHITECTURE.md`
- `last-station/scenes/player/Player.tscn`
- `last-station/autoload/DialogueManager.gd`

## 작업

모든 상호작용 가능한 오브젝트의 기반이 되는 스크립트를 작성하라.

### `last-station/scripts/interactables/interactable_base.gd`

```gdscript
# 모든 상호작용 오브젝트가 상속하는 기반 클래스
class_name InteractableBase
extends Area2D
```

포함할 내용:
- `interactable_id: String` — JSON 데이터 로드 시 사용하는 식별자
- `is_player_nearby: bool` — 플레이어가 근처에 있는지 여부
- `signal interacted(id: String)` — 상호작용 발생 신호
- `_on_body_entered(body: Node2D) -> void` — 플레이어 진입 감지 (`is_player_nearby = true`)
- `_on_body_exited(body: Node2D) -> void` — 플레이어 이탈 감지 (`is_player_nearby = false`)
- `interact() -> void` — 하위 클래스에서 override할 가상 함수

body가 Player인지 확인하는 방법: `body.is_in_group("player")`

Player가 "player" 그룹에 속해 있다고 가정하라. (Player.tscn에 그룹 추가는 이 step에서 하지 않아도 됨 — step 1에서 처리)

## Acceptance Criteria

```bash
ls last-station/scripts/interactables/interactable_base.gd
grep "class_name InteractableBase" last-station/scripts/interactables/interactable_base.gd
grep "is_player_nearby" last-station/scripts/interactables/interactable_base.gd
grep "signal interacted" last-station/scripts/interactables/interactable_base.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/2-interaction/index.json`의 step 0을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "InteractableBase 클래스 생성 — Area2D 상속, is_player_nearby, interacted 신호"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- `DialogueManager`를 이 파일에서 직접 호출하지 마라. 신호로 통신한다.
- `CharacterBody2D`를 상속하지 마라. 반드시 `Area2D`를 상속한다.
