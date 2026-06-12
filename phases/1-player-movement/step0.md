# Step 0: player-scene

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/ARCHITECTURE.md`
- `/docs/UI_GUIDE.md`
- `last-station/project.godot`
- `last-station/autoload/GameState.gd`

## 작업

플레이어 씬 파일을 생성하라.

### `last-station/scenes/player/Player.tscn`

씬 트리 구조:
```
Player (CharacterBody2D)
├── Sprite2D          ← 플레이어 스프라이트 (임시 컬러 사각형으로 시작)
├── CollisionShape2D  ← 충돌 박스 (RectangleShape2D, 12×16 픽셀)
└── InteractionArea (Area2D)   ← 상호작용 감지 영역
    └── CollisionShape2D      ← 상호작용 반경 (CircleShape2D, 반지름 16)
```

`.tscn` 파일 형식 (Godot 4 텍스트 씬):
- `CharacterBody2D`에 스크립트 연결: `res://scripts/player/player_controller.gd`
- `Sprite2D`는 임시로 `modulate = Color(0.4, 0.7, 1.0)` (파란색)로 설정
- `CollisionShape2D`의 shape는 `RectangleShape2D`로, extents = `Vector2(6, 8)`

### `last-station/scripts/player/player_controller.gd`

이 step에서는 스크립트 파일을 스텁으로만 생성하라 (실제 이동 로직은 step 1에서):

```gdscript
extends CharacterBody2D

# step 1에서 구현 예정
func _physics_process(delta: float) -> void:
    pass
```

## Acceptance Criteria

```bash
ls last-station/scenes/player/Player.tscn
ls last-station/scripts/player/player_controller.gd
grep "CharacterBody2D" last-station/scenes/player/Player.tscn
grep "InteractionArea" last-station/scenes/player/Player.tscn
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `.tscn` 파일이 Godot 4 형식(`[gd_scene format=3]`)으로 시작하는지 확인한다.
3. `phases/1-player-movement/index.json`의 step 0을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "Player.tscn 생성 — CharacterBody2D + Sprite2D + CollisionShape2D + InteractionArea"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 이동 로직을 이 step에서 구현하지 마라. player_controller.gd는 스텁만.
- AnimationPlayer나 애니메이션 관련 노드를 추가하지 마라 (MVP 범위 외).
- 실제 스프라이트 이미지가 없으므로 Sprite2D에 texture를 연결하지 마라.
