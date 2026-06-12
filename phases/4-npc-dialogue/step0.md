# Step 0: npc-base

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/ARCHITECTURE.md`
- `last-station/scripts/interactables/interactable_base.gd`
- `last-station/autoload/DialogueManager.gd`
- `last-station/autoload/TimeManager.gd`

## 작업

`InteractableBase`를 상속하는 NPC 기반 스크립트를 작성하라.

### `last-station/scripts/interactables/npc.gd`

```gdscript
class_name NPC
extends InteractableBase
```

포함할 내용:
- `npc_id: String` — data/dialogues/{npc_id}.json 로드 시 사용
- `display_name: String` — NPC 표시 이름
- `is_night_only: bool = false` — 밤에만 등장하는 NPC (열차 승객) 여부

**`_ready()` 구현**
- `interactable_id = npc_id` 설정
- `is_night_only`가 true이면, `TimeManager.phase_changed` 신호를 연결해서 낮에는 `visible = false` 처리

**`interact() -> void` override**
- `DialogueManager.start_dialogue(npc_id)` 호출

**`_on_phase_changed(phase)` 구현**
- `is_night_only == true` 인 경우:
  - `NIGHT` → `visible = true`
  - 그 외 → `visible = false`

## Acceptance Criteria

```bash
ls last-station/scripts/interactables/npc.gd
grep "class_name NPC" last-station/scripts/interactables/npc.gd
grep "extends InteractableBase" last-station/scripts/interactables/npc.gd
grep "DialogueManager.start_dialogue" last-station/scripts/interactables/npc.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/4-npc-dialogue/index.json`의 step 0을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "NPC 클래스 생성 — InteractableBase 상속, is_night_only 처리, DialogueManager 연동"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- `DialogueManager`를 `get_node("/root/DialogueManager")`로 참조하지 마라. Autoload는 클래스명으로 직접 접근한다.
- NPC 대화 데이터를 GDScript 내에 하드코딩하지 마라.
