extends Node
## 퀘스트 수락·진행·완료 상태를 관리하는 싱글톤 (Autoload)

# 퀘스트 시작 신호 (구독자: HUD, 토스트 UI 등)
signal quest_started(quest_id: String)

# 퀘스트 완료 신호 (구독자: HUD, 토스트 UI 등)
signal quest_completed(quest_id: String)

signal quest_updated(quest_id: String)

# 진행 중 퀘스트 {quest_id: {"data": Dictionary, "current_step": int}}
var active_quests: Dictionary = {}

# 완료된 퀘스트 ID 목록
var completed_quests: Array[String] = []


func reset_for_new_game() -> void:
	active_quests.clear()
	completed_quests.clear()


# 퀘스트 수락 — JSON 로드 후 step 0부터 진행 시작
func start_quest(quest_id: String) -> void:
	if is_quest_active(quest_id) or is_quest_completed(quest_id):
		return
	var quest_data: Dictionary = _load_quest(quest_id)
	if quest_data.is_empty():
		return
	active_quests[quest_id] = {
		"data": quest_data,
		"current_step": 0,
	}
	quest_started.emit(quest_id)
	quest_updated.emit(quest_id)


# 퀘스트 진행 — 현재 step의 조건(required_item, required_count)과 비교
func update_quest(quest_id: String, item_id: String, count: int) -> void:
	if not is_quest_active(quest_id):
		return
	var quest: Dictionary = active_quests[quest_id]
	var steps: Array = quest["data"].get("steps", [])
	var current_step: int = quest["current_step"]
	if current_step >= steps.size():
		return
	var step: Dictionary = steps[current_step]
	if item_id != step.get("required_item", ""):
		return
	if count < int(step.get("required_count", 0)):
		return
	quest["current_step"] = current_step + 1
	quest_updated.emit(quest_id)
	if quest["current_step"] >= steps.size():
		complete_quest(quest_id)


# 퀘스트 완료 — completed_quests로 이동 + 완료 신호 발행
func complete_quest(quest_id: String) -> void:
	if not is_quest_active(quest_id):
		return
	active_quests.erase(quest_id)
	completed_quests.append(quest_id)
	quest_completed.emit(quest_id)
	quest_updated.emit(quest_id)


func get_current_step(quest_id: String) -> int:
	if not is_quest_active(quest_id):
		return -1
	return int(active_quests[quest_id].get("current_step", 0))


func is_quest_active(quest_id: String) -> bool:
	return active_quests.has(quest_id)


func is_quest_completed(quest_id: String) -> bool:
	return completed_quests.has(quest_id)


# data/quests/{quest_id}.json 로드 (실패 시 빈 Dictionary + 경고)
func _load_quest(quest_id: String) -> Dictionary:
	var path: String = "res://data/quests/" + quest_id + ".json"
	if not FileAccess.file_exists(path):
		push_warning("QuestManager: 퀘스트 파일 없음 — " + path)
		return {}
	var file: FileAccess = FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_warning("QuestManager: 퀘스트 파일 열기 실패 — " + path)
		return {}
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY:
		push_warning("QuestManager: JSON 파싱 실패 — " + path)
		return {}
	return parsed
