# Step 3: dialogue-manager

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/ARCHITECTURE.md`
- `/docs/ADR.md`
- `last-station/autoload/DialogueManager.gd`
- `last-station/scenes/ui/DialogueBox.tscn`
- `last-station/scripts/dialogue/dialogue_box.gd`

## 작업

`DialogueManager.gd`에 JSON 로드 및 대화 흐름 제어 로직을 구현하라.

### JSON 대화 파일 형식

`data/dialogues/{npc_id}.json` 형식:
```json
{
  "npc_id": "old_man",
  "name": "마을 노인",
  "lines": [
    { "text": "어서오게, 오랜만에 손님이 왔구먼." },
    { "text": "이 마을도 옛날엔 참 시끌벅적했지..." }
  ]
}
```

### DialogueManager.gd 구현

기존 스텁을 채워라:

**변수 추가**
- `_current_lines: Array = []` — 현재 대화 줄 목록
- `_current_index: int = 0` — 현재 줄 인덱스
- `_is_active: bool = false` — 대화 진행 중 여부
- `_dialogue_box: Node = null` — DialogueBox 씬 참조

**`start_dialogue(npc_id: String) -> void` 구현**
1. `_load_dialogue(npc_id)` 호출해서 `_current_lines` 채우기
2. `_is_active = true`, `_current_index = 0`
3. `dialogue_started` 신호 발행
4. `_show_current_line()` 호출

**`next_line() -> void` 구현**
- `_current_index` 증가
- 줄이 남아있으면 `_show_current_line()`
- 마지막 줄이면 `_end_dialogue()` 호출

**`_load_dialogue(npc_id: String) -> Array` 구현**
- `"res://data/dialogues/" + npc_id + ".json"` 경로에서 JSON 로드
- 파일이 없으면 빈 배열 반환 + `push_warning()` 출력

**`_end_dialogue() -> void` 구현**
- `_is_active = false`
- `dialogue_ended` 신호 발행

### 테스트용 샘플 데이터 생성

`last-station/data/dialogues/old_man.json`:
```json
{
  "npc_id": "old_man",
  "name": "마을 노인",
  "lines": [
    { "text": "어서오게, 오랜만에 손님이 왔구먼." },
    { "text": "이 역... 오래됐지. 많은 사람들이 떠났어." }
  ]
}
```

## Acceptance Criteria

```bash
grep "start_dialogue" last-station/autoload/DialogueManager.gd
grep "_load_dialogue" last-station/autoload/DialogueManager.gd
grep "FileAccess" last-station/autoload/DialogueManager.gd
ls last-station/data/dialogues/old_man.json
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. JSON 로드 실패 시 crash가 아닌 경고만 출력하는지 코드로 확인한다.
3. `phases/2-interaction/index.json`의 step 3을 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "DialogueManager 구현 — JSON 로드, 줄 순서 진행, dialogue_started/ended 신호, old_man.json 샘플 데이터"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 대화 데이터를 GDScript 코드 안에 하드코딩하지 마라. 반드시 JSON에서 로드한다.
- `DialogueBox` 씬을 DialogueManager가 직접 `add_child`로 인스턴스화하지 마라. DialogueBox는 World 씬에 배치되어 신호를 수신한다.
