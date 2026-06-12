# 아키텍처: Last Station

## 기술 스택
| 항목 | 선택 |
|------|------|
| 엔진 | Godot 4.6 stable |
| 언어 | GDScript (typed) |
| 뷰 | 2D top-down pixel art |
| 아트 | Aseprite |
| 데이터 | JSON files |
| 버전 관리 | Git + GitHub |
| 배포 타겟 | Steam PC (Windows 우선) |

## 디렉토리 구조
```
last-station/
├── scenes/
│   ├── player/          # Player.tscn, 이동·애니메이션
│   ├── world/           # 월드 맵, 타일맵
│   ├── ui/              # DialogueBox.tscn, HUD.tscn
│   ├── npcs/            # NPC 개별 씬
│   ├── train/           # 열차 도착 씬
│   └── buildings/       # 온실, 카페, 게스트룸
│
├── scripts/
│   ├── player/          # player_controller.gd
│   ├── systems/         # day_night.gd, camera.gd
│   ├── quests/          # quest_data.gd
│   ├── dialogue/        # dialogue_parser.gd
│   ├── save/            # save_data.gd
│   └── interactables/   # interactable_base.gd, npc.gd
│
├── assets/
│   ├── sprites/         # 플레이어, NPC, 오브젝트 스프라이트
│   ├── tilesets/        # 월드 타일셋
│   ├── ui/              # UI 패널, 아이콘
│   ├── audio/           # BGM, SFX
│   └── fonts/           # 픽셀 비트맵 폰트
│
├── data/
│   ├── dialogues/       # npc_*.json
│   ├── quests/          # quest_*.json
│   ├── items/           # items.json
│   └── npcs/            # npc_definitions.json
│
└── autoload/            # 전역 싱글톤 (project.godot에 등록)
    ├── GameState.gd
    ├── TimeManager.gd
    ├── QuestManager.gd
    ├── DialogueManager.gd
    └── SaveManager.gd
```

## Autoload 싱글톤 역할
| 싱글톤 | 역할 |
|--------|------|
| `GameState` | 전역 게임 변수 (현재 날짜, 플레이어 스탯 등) |
| `TimeManager` | 낮/밤 4단계 시간 흐름, 신호 발행 |
| `QuestManager` | 퀘스트 수락·진행·완료 상태 관리 |
| `DialogueManager` | JSON 대화 로드, 대화 박스 제어 |
| `SaveManager` | JSON 직렬화로 저장/불러오기 |

## 패턴
- **Autoload Singleton**: 전역 상태는 autoload에만 둔다. 씬 간 직접 참조 금지.
- **Signal 기반 통신**: 타임매니저가 `day_changed`, `night_started` 신호를 발행하면 각 씬이 구독.
- **Data-Driven**: NPC 대화·퀘스트 조건은 GDScript에 하드코딩하지 않고 JSON에서 로드.
- **Scene per Entity**: NPC, 건물, 상호작용 오브젝트는 각자 독립 씬으로 분리.

## 데이터 흐름
```
플레이어 E키 입력
  → InteractableBase.interact() 호출
  → DialogueManager.start_dialogue(npc_id) 호출
  → data/dialogues/npc_id.json 로드
  → DialogueBox UI에 텍스트 출력
  → 대화 완료 → QuestManager.check_trigger(npc_id) 호출
  → 퀘스트 조건 충족 시 GameState 업데이트
  → SaveManager.save() 자동 저장 (매일 밤 종료 시)
```

## 저장 데이터 구조 (JSON)
```json
{
  "player": { "position_x": 120, "position_y": 80 },
  "time": { "day": 5, "phase": "morning" },
  "quests": { "quest_strawberry_jam": "completed" },
  "buildings": { "greenhouse": true, "cafe": false, "guest_room": false }
}
```

## 상태 관리
- 런타임 전역 상태: `GameState` autoload 변수
- 씬 내부 상태: 각 씬 스크립트 로컬 변수
- 영속 상태: `SaveManager`가 JSON으로 직렬화 → `user://save.json`
