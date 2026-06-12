extends CanvasLayer

const FADE_IN_DURATION: float = 0.15
const DISPLAY_DURATION: float = 2.0
const FADE_OUT_DURATION: float = 0.25

@onready var panel: PanelContainer = $Panel
@onready var message_label: Label = $Panel/Margin/MessageLabel

var _tween: Tween = null


func _ready() -> void:
	visible = false
	QuestManager.quest_started.connect(_on_quest_started)
	QuestManager.quest_completed.connect(_on_quest_completed)
	QuestManager.quest_updated.connect(_on_quest_updated)


func show_message(message: String) -> void:
	if _tween != null and _tween.is_valid():
		_tween.kill()
	message_label.text = message
	panel.modulate.a = 0.0
	visible = true
	_tween = create_tween()
	_tween.tween_property(panel, "modulate:a", 1.0, FADE_IN_DURATION)
	_tween.tween_interval(DISPLAY_DURATION)
	_tween.tween_property(panel, "modulate:a", 0.0, FADE_OUT_DURATION)
	_tween.tween_callback(hide)


func _on_quest_started(quest_id: String) -> void:
	show_message(LocalizationManager.format("quest_started", [_get_quest_title(quest_id)]))


func _on_quest_completed(_quest_id: String) -> void:
	show_message(LocalizationManager.text("quest_complete"))


func _on_quest_updated(quest_id: String) -> void:
	if QuestManager.is_quest_completed(quest_id):
		return
	if quest_id == "strawberry_jam_01" and GameState.strawberry_jam_quest_state != "STARTED":
		show_message(LocalizationManager.format("quest_updated", [GameState.strawberry_jam_quest_state.capitalize()]))


func _get_quest_title(quest_id: String) -> String:
	if quest_id == "strawberry_jam_01":
		return LocalizationManager.text("quest_strawberry_title")
	if QuestManager.active_quests.has(quest_id):
		var quest: Dictionary = QuestManager.active_quests[quest_id]
		var data: Dictionary = quest.get("data", {})
		return data.get("title", quest_id)
	return quest_id
