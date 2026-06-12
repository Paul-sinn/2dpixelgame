# Step 1: godot-project-config

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/ARCHITECTURE.md`
- `/docs/UI_GUIDE.md`

이전 step에서 생성한 폴더 구조를 확인하라:
- `last-station/` 디렉토리가 존재하는지 확인

## 작업

`last-station/project.godot` 파일을 생성하라. 이 파일은 Godot 4 프로젝트 설정 파일이다.

아래 설정을 반드시 포함하라:

**해상도 (UI_GUIDE.md 기준)**
- 기본 뷰포트: 320×180
- 스트레치 모드: `canvas_items`
- 스트레치 종횡비: `keep` (integer scale 효과)
- 윈도우 초기 크기: 1280×720

**렌더링**
- 2D 스냅: 픽셀 스냅 활성화 (`snap_2d_transforms_to_pixel = true`, `snap_2d_vertices_to_pixel = true`)

**입력 맵 (Input Map)**
- `move_up`: W, Arrow Up
- `move_down`: S, Arrow Down
- `move_left`: A, Arrow Left
- `move_right`: D, Arrow Right
- `interact`: E키

**Autoload 등록** (step 2에서 파일을 만들 예정이므로 경로만 등록):
- `GameState` → `res://autoload/GameState.gd`
- `TimeManager` → `res://autoload/TimeManager.gd`
- `QuestManager` → `res://autoload/QuestManager.gd`
- `DialogueManager` → `res://autoload/DialogueManager.gd`
- `SaveManager` → `res://autoload/SaveManager.gd`

project.godot 형식 예시:
```ini
[gd_resource type="ProjectSettings"]

[application]
config/name="Last Station"
run/main_scene="res://scenes/world/World.tscn"

[display]
window/size/viewport_width=320
window/size/viewport_height=180
window/size/initial_position_type=2
window/size/initial_screen=0
window/stretch/mode="canvas_items"
window/stretch/aspect="keep"

[rendering]
2d/snap/snap_2d_transforms_to_pixel=true
2d/snap/snap_2d_vertices_to_pixel=true
```

## Acceptance Criteria

```bash
# project.godot 파일이 존재하는지 확인
ls last-station/project.godot

# 파일 안에 핵심 설정이 있는지 확인
grep "viewport_width=320" last-station/project.godot
grep "interact" last-station/project.godot
grep "GameState" last-station/project.godot
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/0-project-setup/index.json`의 step 1을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "project.godot 생성 — 320x180, 픽셀스냅, 입력맵, Autoload 5개 등록"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- Godot 에디터를 실행하지 마라. 파일을 직접 텍스트로 작성한다.
- 해상도를 1280×720으로 설정하지 마라. 뷰포트는 반드시 320×180이다.
- Autoload 파일을 이 step에서 생성하지 마라. project.godot에 경로만 등록한다.
