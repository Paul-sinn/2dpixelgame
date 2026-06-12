# Step 1: save-triggers

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `last-station/autoload/SaveManager.gd`
- `last-station/autoload/TimeManager.gd`
- `last-station/scenes/world/World.tscn`

## 작업

자동 저장 트리거를 구현하라.

### 저장 시점

1. **매일 밤(NIGHT 단계 진입 시)** 자동 저장
2. **게임 종료 시** 자동 저장 (`_notification(NOTIFICATION_WM_CLOSE_REQUEST)`)

### World.tscn 또는 별도 AutoSave 스크립트

`last-station/scripts/systems/auto_save.gd`:

```gdscript
extends Node

func _ready() -> void:
    TimeManager.phase_changed.connect(_on_phase_changed)
    get_tree().root.close_requested.connect(_on_close_requested)

func _on_phase_changed(phase: TimeManager.Phase) -> void:
    if phase == TimeManager.Phase.NIGHT:
        SaveManager.save()

func _on_close_requested() -> void:
    SaveManager.save()
    get_tree().quit()
```

이 스크립트를 World.tscn의 자식 노드로 추가하거나, Autoload에 등록하라. World 씬에 자식으로 추가하는 방법을 선호한다.

`project.godot`에 `display/window/size/borderless = false`와 `close_requested` 처리를 위해:
```ini
[application]
config/quit_on_go_back=false
```
추가 여부를 판단하고 필요하면 추가하라.

## Acceptance Criteria

```bash
ls last-station/scripts/systems/auto_save.gd
grep "phase_changed" last-station/scripts/systems/auto_save.gd
grep "SaveManager.save" last-station/scripts/systems/auto_save.gd
grep "close_requested" last-station/scripts/systems/auto_save.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/9-save-load/index.json`의 step 1을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "AutoSave 구현 — 밤 전환 시 자동저장, 게임 종료 시 저장"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 매 프레임마다 저장하지 마라. 지정된 트리거 시점에만.
- 저장 중 로딩 화면을 추가하지 마라 (MVP에서 저장은 즉각적으로 처리).
