extends Node
## JSON 대화 데이터 로드 및 대화 박스 제어 싱글톤 (Autoload)

# 대화 시작 신호 (구독자: 대화 박스 UI, 플레이어 입력 잠금 등)
signal dialogue_started(npc_id: String)

# 대화 종료 신호 (구독자: 대화 박스 UI, QuestManager 등)
signal dialogue_ended(npc_id: String)

var _current_lines: Array = []
var _current_index: int = 0
var _is_active: bool = false
var _dialogue_box: Node = null

var _current_npc_id: String = ""
var _current_npc_name: String = ""
var _current_portrait_id: String = ""


# World 씬에 배치된 DialogueBox가 자신을 등록 (DialogueManager는 씬을 직접 생성하지 않음)
func register_dialogue_box(box: Node) -> void:
	_dialogue_box = box


# 대화 시작 — JSON 로드 + 대화 박스 표시
func start_dialogue(npc_id: String) -> void:
	if _is_active:
		return
	_current_lines = _load_dialogue(npc_id)
	if _current_lines.is_empty():
		return
	_current_npc_id = npc_id
	_current_portrait_id = npc_id
	_is_active = true
	_current_index = 0
	dialogue_started.emit(npc_id)
	_show_current_line()


func start_inline_dialogue(speaker_name: String, lines: Array[String]) -> void:
	if _is_active:
		return
	_current_lines = []
	for text: String in lines:
		_current_lines.append({"text": text})
	if _current_lines.is_empty():
		return
	_current_npc_id = ""
	_current_portrait_id = ""
	_current_npc_name = LocalizationManager.speaker(speaker_name)
	_is_active = true
	_current_index = 0
	dialogue_started.emit(_current_npc_id)
	_show_current_line()


func is_active() -> bool:
	return _is_active


# 다음 대사로 진행 — 줄이 남아있으면 표시, 마지막 줄이면 종료
func next_line() -> void:
	if not _is_active:
		return
	_current_index += 1
	if _current_index < _current_lines.size():
		_show_current_line()
	else:
		_end_dialogue()


# data/dialogues/npc_id.json에서 대사 배열 로드 (실패 시 빈 배열 + 경고)
func _load_dialogue(npc_id: String) -> Array:
	var localized_path: String = "res://data/dialogues/" + GameState.language_code + "/" + npc_id + ".json"
	var path: String = localized_path if FileAccess.file_exists(localized_path) else "res://data/dialogues/" + npc_id + ".json"
	if not FileAccess.file_exists(path):
		push_warning("DialogueManager: 대화 파일 없음 — " + path)
		return []
	var file: FileAccess = FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_warning("DialogueManager: 대화 파일 열기 실패 — " + path)
		return []
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY:
		push_warning("DialogueManager: JSON 파싱 실패 — " + path)
		return []
	var data: Dictionary = parsed
	_current_npc_name = data.get("name", "")
	return data.get("lines", [])


# 현재 줄을 대화 박스에 표시
func _show_current_line() -> void:
	var line: Dictionary = _current_lines[_current_index]
	if _dialogue_box != null:
		_dialogue_box.show_dialogue(_current_npc_name, line.get("text", ""), _current_portrait_id)


# 대화 종료 — 상태 초기화 + 종료 신호 발행
func _end_dialogue() -> void:
	_is_active = false
	var ended_npc_id: String = _current_npc_id
	_current_lines = []
	_current_index = 0
	_current_npc_id = ""
	_current_portrait_id = ""
	dialogue_ended.emit(ended_npc_id)
