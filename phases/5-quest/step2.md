# Step 2: quest-ui

## 읽어야 할 파일

먼저 아래 파일들을 읽고 프로젝트의 아키텍처와 설계 의도를 파악하라:

- `/CLAUDE.md`
- `/docs/UI_GUIDE.md`
- `last-station/autoload/QuestManager.gd`
- `last-station/scenes/world/World.tscn`

## 작업

퀘스트 알림 토스트 UI를 생성하라.

### `last-station/scenes/ui/QuestToast.tscn`

씬 트리:
```
QuestToast (CanvasLayer)
└── Panel
    ├── IconLabel (Label)   ← "✦" 아이콘
    └── MessageLabel (Label) ← 퀘스트 메시지
```

위치: 화면 우상단 (`anchor_right=1, anchor_top=0, offset_left=-200`)

### `last-station/scripts/ui/quest_toast.gd`

구현:
- `_ready()` — `QuestManager.quest_started` / `quest_completed` 신호 연결
- `show_new_quest(quest_id: String) -> void` — "✦ 새 퀘스트: {title}" 표시 후 2초 뒤 페이드아웃
- `show_quest_complete(quest_id: String) -> void` — "✔ 퀘스트 완료!" 표시 후 2초 뒤 페이드아웃
- 페이드아웃: `create_tween()`으로 `modulate.a`를 0으로 0.3초간 전환 후 `hide()`

퀘스트 제목은 `QuestManager`를 통해 로드된 JSON에서 가져온다.

### World.tscn 수정

`QuestToast` 씬을 World.tscn에 추가하라.

## Acceptance Criteria

```bash
ls last-station/scenes/ui/QuestToast.tscn
ls last-station/scripts/ui/quest_toast.gd
grep "quest_started" last-station/scripts/ui/quest_toast.gd
grep "create_tween" last-station/scripts/ui/quest_toast.gd
```

## 검증 절차

1. 위 AC 커맨드를 실행한다.
2. `phases/5-quest/index.json`의 step 2를 업데이트한다:
   - 성공 → `"status": "completed"`, `"summary": "QuestToast UI 생성 — 우상단 알림, quest_started/completed 신호 수신, tween 페이드아웃"`
   - 실패 → `"status": "error"`, `"error_message": "구체적 에러 내용"`

## 금지사항

- 토스트가 쌓이지 않도록 동시에 여러 개가 표시되지 않게 처리하라.
- 블러나 그림자 효과를 추가하지 마라 (UI_GUIDE 금지사항).
