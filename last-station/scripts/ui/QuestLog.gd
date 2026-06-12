extends CanvasLayer

@onready var title_label: Label = $Panel/TitleLabel
@onready var quest_title_label: Label = $Panel/QuestTitleLabel
@onready var status_label: Label = $Panel/StatusLabel
@onready var objective_label: Label = $Panel/ObjectiveLabel
@onready var hint_label: Label = $Panel/HintLabel

var _last_snapshot: String = ""


func _ready() -> void:
	add_to_group("gameplay_menu")
	visible = false
	QuestManager.quest_started.connect(_on_quest_changed)
	QuestManager.quest_completed.connect(_on_quest_changed)
	QuestManager.quest_updated.connect(_on_quest_changed)
	LocalizationManager.language_changed.connect(_on_language_changed)
	_update_labels()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey:
		var key_event: InputEventKey = event as InputEventKey
		if key_event.pressed and not key_event.echo:
			if key_event.keycode == KEY_Q or key_event.physical_keycode == KEY_Q:
				_toggle()


func _process(_delta: float) -> void:
	if not visible:
		return
	var snapshot: String = _get_snapshot()
	if snapshot != _last_snapshot:
		_last_snapshot = snapshot
		_update_labels()


func close_menu() -> void:
	visible = false


func _toggle() -> void:
	if visible:
		close_menu()
		return
	get_tree().call_group("gameplay_menu", "close_menu")
	_last_snapshot = _get_snapshot()
	_update_labels()
	visible = true


func _update_labels() -> void:
	title_label.text = LocalizationManager.text("quest_log_title")
	hint_label.text = LocalizationManager.text("quest_log_hint")
	if QuestManager.is_quest_completed("strawberry_jam_01"):
		quest_title_label.text = LocalizationManager.text("quest_strawberry_title")
		status_label.text = LocalizationManager.text("quest_status_complete")
		objective_label.text = LocalizationManager.text("task_complete")
		return
	if QuestManager.is_quest_active("strawberry_jam_01") or GameState.strawberry_jam_quest_state != "NOT_STARTED":
		quest_title_label.text = LocalizationManager.text("quest_strawberry_title")
		status_label.text = LocalizationManager.text("quest_status_active")
		objective_label.text = "%s: %s" % [
			LocalizationManager.text("quest_objective_label"),
			_get_current_objective(),
		]
		return
	quest_title_label.text = LocalizationManager.text("quest_status_none")
	status_label.text = ""
	objective_label.text = _get_current_objective()


func _get_current_objective() -> String:
	if GameState.strawberry_jam_quest_state == "JAM_COOKED":
		return LocalizationManager.text("task_return_passenger")
	if GameState.strawberry_jam_quest_state == "RECIPE_UNLOCKED":
		if GameState.get_item_count("strawberries") < 3:
			return LocalizationManager.text("task_grow")
		if GameState.get_item_count("sugar") < 1:
			return LocalizationManager.text("task_sugar")
		return LocalizationManager.text("task_cook")
	if GameState.strawberry_jam_quest_state == "STARTED":
		return LocalizationManager.text("task_old_man")
	if GameState.current_day >= 2 and TimeManager.is_night_shift():
		if not GameState.platform_lights_on:
			return LocalizationManager.text("task_lights")
		if not GameState.train_arrived:
			return LocalizationManager.text("task_wait_train")
		return LocalizationManager.text("task_talk_passenger")
	if GameState.current_day == 1:
		return LocalizationManager.text("task_farm")
	return LocalizationManager.text("task_prepare")


func _get_snapshot() -> String:
	return "%s:%s:%d:%d:%d:%d:%s" % [
		GameState.strawberry_jam_quest_state,
		str(QuestManager.is_quest_completed("strawberry_jam_01")),
		GameState.get_item_count("strawberries"),
		GameState.get_item_count("sugar"),
		GameState.get_item_count("strawberry_jam"),
		GameState.current_day,
		GameState.language_code,
	]


func _on_quest_changed(_quest_id: String) -> void:
	if visible:
		_last_snapshot = ""
		_update_labels()


func _on_language_changed(_language_code: String) -> void:
	_last_snapshot = ""
	if visible:
		_update_labels()
