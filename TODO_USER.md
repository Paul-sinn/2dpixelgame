# 사용자 확인 필요 항목 (2026-06-12 작성)

자리 비운 동안 하네스는 phase 0 → 9 순서로 자동 진행 중입니다.
아래 항목들은 **본인 권한/결정이 필요해서 제가 진행하지 않은 것들**입니다.

---

## 1. 돌아오면 바로 확인할 것

### Godot 에디터로 게임 실행 확인 (중요)
하네스가 만든 코드는 텍스트 기반 검증만 거쳤습니다. 실제로 게임이 뜨는지 눈으로 확인 필요:
```
C:\Users\PAUL SHIN\AppData\Local\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.6.3-stable_win64.exe
```
- 실행 → Import → `유령열차/last-station/project.godot` 선택
- F5로 게임 실행 → WASD 이동, E키 상호작용 동작 확인

### GitHub에 push 여부 결정
- 하네스가 만든 커밋들이 로컬 브랜치(`feat-0-project-setup` 등)에 쌓여 있습니다.
- 원격에 올리려면 알려주세요. 아니면 직접: `git push -u origin <브랜치명>`
- 브랜치들을 main에 merge할지도 결정 필요합니다.

---

## 2. 구매/계정 결정 필요

### Aseprite (아트 툴, 유료 ~$19.99)
- 기술 스택에 포함되어 있지만 유료라서 설치 안 했습니다.
- 옵션: Steam에서 구매 / 공식 사이트 구매 / 무료 대안 LibreSprite, Piskel
- 현재 게임은 임시 색상 사각형으로 만들어지고 있어서 당장은 없어도 됩니다.

### Steam 파트너 계정 (출시 단계에서)
- Steamworks 등록비 $100 (앱당)
- MVP 완성 후에 결정하면 됩니다. 지금은 불필요.

### 픽셀 폰트 라이선스
- UI_GUIDE에 적은 한글 픽셀 폰트(NeoDunggeunmo 등)는 무료(OFL)지만,
  다운로드해서 `last-station/assets/fonts/`에 넣는 건 확인 후 진행하겠습니다.

---

## 3. 진행 상황 (자동 업데이트되는 곳)

- 전체 현황: `phases/index.json`
- phase별 상세: `phases/{phase-dir}/index.json`
- 막힌 step이 있으면 해당 index.json에 `"blocked"` + 사유가 기록됩니다.

## 4. 문제 생겼을 때

- step이 `error`로 멈춰 있으면: 해당 `phases/{phase}/index.json`에서
  `"status": "error"` → `"pending"`으로 바꾸고 `error_message` 삭제 후:
  ```
  python scripts/execute.py {phase-dir}
  ```
- 제가 세션에 있으면 그냥 "이어서 진행해줘"라고 하면 됩니다.
