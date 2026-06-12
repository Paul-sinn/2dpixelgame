# Step 0: folder-structure

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/ARCHITECTURE.md`

## 작업

Last Station Godot 프로젝트의 전체 폴더 구조를 생성하라. 프로젝트 루트는 `/last-station/` 이다.

생성할 디렉토리 목록 (프로젝트 루트 기준):

```
scenes/player/
scenes/world/
scenes/ui/
scenes/npcs/
scenes/train/
scenes/buildings/

scripts/player/
scripts/systems/
scripts/quests/
scripts/dialogue/
scripts/save/
scripts/interactables/

assets/sprites/
assets/tilesets/
assets/ui/
assets/audio/
assets/fonts/

data/dialogues/
data/quests/
data/items/
data/npcs/

autoload/
```

각 빈 디렉토리에는 `.gitkeep` 파일을 생성하라 (Git이 빈 폴더를 추적하도록).

최상위에 `last-station/` 디렉토리 자체가 없다면 생성하라. 단, 이미 존재하면 기존 파일을 건드리지 마라.

## Acceptance Criteria

```bash
# 모든 디렉토리가 존재하는지 확인
ls last-station/scenes/player
ls last-station/scripts/autoload   # 혹은 last-station/autoload/
ls last-station/data/dialogues
```

## 검증 절차

1. 위 디렉토리들이 실제로 생성됐는지 확인한다.
2. 각 디렉토리에 `.gitkeep`이 있는지 확인한다.
3. `phases/0-project-setup/index.json`의 step 0을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "last-station/ 전체 폴더 구조 및 .gitkeep 생성 완료"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 기존 파일을 덮어쓰지 마라.
- `last-station/` 외부 디렉토리를 수정하지 마라.
- Godot .tscn 또는 .gd 파일을 이 step에서 만들지 마라. 폴더 구조만 생성한다.
