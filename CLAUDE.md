# 프로젝트: Last Station

## 기술 스택
- Engine: Godot 4.6 stable
- Language: GDScript (typed — 변수·반환값 타입 명시)
- View: 2D top-down pixel art, 320×180 기준 해상도 (integer scale)
- Art: Aseprite (16×16 타일, 16×32 플레이어)
- Data: JSON (대화·퀘스트·아이템 정의)
- VCS: Git + GitHub (`Paul-sinn/2dpixelgame`)
- Target: Steam PC (Windows 우선)

## 아키텍처 규칙

- CRITICAL: 전역 상태는 반드시 `autoload/` 싱글톤에만 둔다. 씬에서 다른 씬을 직접 참조(`get_node("/root/...")`)하지 말 것.
- CRITICAL: NPC 대화·퀘스트 조건을 GDScript에 하드코딩하지 않는다. 반드시 `data/` 폴더의 JSON 파일에서 로드한다.
- CRITICAL: `autoload/` 싱글톤끼리 서로 직접 호출하지 않는다. 신호(Signal)를 통해 통신한다.
- 씬은 `scenes/` 하위 카테고리 폴더에, 스크립트는 `scripts/` 하위 카테고리 폴더에 배치한다.
- 상호작용 가능한 오브젝트는 `scripts/interactables/interactable_base.gd`를 상속한다.
- 저장 파일 경로: `user://save.json` (단일 파일)
- 시간 단계: `morning` / `afternoon` / `evening` / `night` 4단계만 사용한다. 실수형 시간 변수 금지.

## Autoload 싱글톤 목록
| 파일 | 역할 |
|------|------|
| `autoload/GameState.gd` | 전역 변수 (현재 날짜, 플레이어 위치 등) |
| `autoload/TimeManager.gd` | 시간 단계 전진, `day_changed` · `phase_changed` 신호 발행 |
| `autoload/QuestManager.gd` | 퀘스트 수락·진행·완료 상태 관리 |
| `autoload/DialogueManager.gd` | JSON 대화 로드, 대화 박스 제어 |
| `autoload/SaveManager.gd` | `user://save.json` 직렬화/역직렬화 |

## 개발 프로세스
- CRITICAL: 한 step에서 한 모듈만 수정한다. 여러 모듈을 동시에 고치지 말 것.
- 커밋 메시지는 conventional commits 형식: `feat:`, `fix:`, `docs:`, `refactor:`, `chore:`
- 하네스 실행 시 step 완료 후 반드시 `phases/{phase}/index.json`의 해당 step `status`를 업데이트한다.
- MVP 범위 밖 기능(전투, 멀티, Steam SDK 등)을 미리 구현하지 않는다.

## 명령어
```bash
# 하네스 실행
python3 scripts/execute.py <phase-dir>          # 순차 실행
python3 scripts/execute.py <phase-dir> --push   # 실행 후 원격 push

# Godot CLI (Godot 설치 후 PATH 설정 필요)
godot --editor                                  # 에디터 열기
godot --path . --export-debug "Windows Desktop" # 디버그 빌드 export
godot --path . --headless --script res://scripts/tests/run_tests.gd  # 테스트 실행
```

## 참고 문서
- `docs/PRD.md` — 게임 목표·기능·MVP 범위
- `docs/ARCHITECTURE.md` — 폴더 구조·데이터 흐름·저장 스키마
- `docs/ADR.md` — 기술 선택 근거 (Godot, GDScript, JSON, Autoload 등)
- `docs/UI_GUIDE.md` — 색상 팔레트·해상도·컴포넌트 스펙
