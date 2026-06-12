# Step 2: camera-follow

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/ARCHITECTURE.md`
- `/docs/UI_GUIDE.md`
- `last-station/scenes/player/Player.tscn`
- `last-station/scripts/player/player_controller.gd`
- `last-station/project.godot`

## 작업

Player 씬에 카메라를 추가하고, 픽셀 퍼펙트 팔로우를 설정하라.

### Player.tscn 수정

`Player` 노드의 자식으로 `Camera2D`를 추가하라:

```
Player (CharacterBody2D)
├── Sprite2D
├── CollisionShape2D
├── InteractionArea (Area2D)
│   └── CollisionShape2D
└── Camera2D          ← 추가
```

`Camera2D` 설정:
- `enabled = true`
- `zoom = Vector2(1, 1)` — 320×180 뷰포트가 이미 올바른 크기이므로 zoom 조작 불필요
- `position_smoothing_enabled = false` — 픽셀 게임에서 스무딩은 흐릿함을 유발하므로 비활성화
- `drag_horizontal_enabled = false`
- `drag_vertical_enabled = false`

### 월드 씬 생성 (테스트용)

`last-station/scenes/world/World.tscn`을 생성하라 (Player를 배치해서 실행 테스트 가능하도록):

씬 트리:
```
World (Node2D)
└── Player (인스턴스, res://scenes/player/Player.tscn)
```

`project.godot`의 `run/main_scene`이 `res://scenes/world/World.tscn`을 가리키는지 확인하라.

## Acceptance Criteria

```bash
grep "Camera2D" last-station/scenes/player/Player.tscn
grep "position_smoothing_enabled" last-station/scenes/player/Player.tscn
ls last-station/scenes/world/World.tscn
grep "Player.tscn" last-station/scenes/world/World.tscn
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. Camera2D가 Player의 자식으로 배치됐는지 확인한다 (부모가 Camera2D가 아닌지).
3. `phases/1-player-movement/index.json`의 step 2를 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "Camera2D를 Player 자식으로 추가 (스무딩 off), World.tscn 생성 및 Player 인스턴스 배치"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- `position_smoothing_enabled = true`로 설정하지 마라. 픽셀 아트가 흐릿해진다.
- Camera2D를 World 씬의 독립 노드로 배치하지 마라. 반드시 Player의 자식이어야 한다.
- TileMap을 이 step에서 추가하지 마라. 빈 World 씬으로 충분하다.
