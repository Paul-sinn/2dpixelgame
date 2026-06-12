# Step 2: dialogue-box-ui

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/UI_GUIDE.md`
- `last-station/autoload/DialogueManager.gd`

## 작업

대화 박스 UI 씬을 생성하라.

### `last-station/scenes/ui/DialogueBox.tscn`

씬 트리:
```
DialogueBox (CanvasLayer)
└── Panel (Panel)                  ← 배경 패널, 화면 하단 고정
    ├── NameLabel (Label)          ← NPC 이름 표시
    ├── TextLabel (RichTextLabel)  ← 대화 텍스트 (타이핑 효과용)
    └── ContinueIndicator (Label) ← "▼" 다음 줄 표시
```

레이아웃 설정 (UI_GUIDE.md 기준):
- `Panel` 앵커: 하단 전체 (`anchor_left=0, anchor_right=1, anchor_top=0.75, anchor_bottom=1`)
- `Panel` 배경색: 낮 기준 `#F5E6C8` (밤에는 `#1C1C2E`로 변경 — 이 step에서는 기본값만)
- `NameLabel` 폰트 크기: 8px
- `TextLabel` 폰트 크기: 8px, `bbcode_enabled = true`
- `ContinueIndicator` 텍스트: `"▼"`, 우하단 정렬

### `last-station/scripts/dialogue/dialogue_box.gd`

`DialogueBox.tscn`에 연결할 스크립트.

포함할 내용:
- `@onready` 변수로 각 자식 노드 참조
- `show_dialogue(speaker_name: String, text: String) -> void` — 이름과 텍스트 표시
- `hide_dialogue() -> void` — 패널 숨기기
- `_ready()` 에서 `DialogueManager.dialogue_started` / `dialogue_ended` 신호 연결

초기 상태: `visible = false`

## Acceptance Criteria

```bash
ls last-station/scenes/ui/DialogueBox.tscn
ls last-station/scripts/dialogue/dialogue_box.gd
grep "CanvasLayer" last-station/scenes/ui/DialogueBox.tscn
grep "show_dialogue" last-station/scripts/dialogue/dialogue_box.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/2-interaction/index.json`의 step 2를 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "DialogueBox.tscn 생성 — CanvasLayer, Panel(하단), NameLabel, TextLabel, ContinueIndicator"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 타이핑 애니메이션(글자 하나씩 출력)을 이 step에서 구현하지 마라. 텍스트 직접 설정만.
- DialogueManager의 로직을 이 파일에 넣지 마라. UI 표시만 담당한다.
