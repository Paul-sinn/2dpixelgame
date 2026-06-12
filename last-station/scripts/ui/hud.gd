extends CanvasLayer

@onready var day_label: Label = $Panel/Margin/VBox/DayLabel
@onready var clock_label: Label = $ClockPanel/Margin/ClockLabel

var _last_clock_text: String = ""

var _phase_names: Dictionary = {
	TimeManager.Phase.MORNING: "phase_morning",
	TimeManager.Phase.AFTERNOON: "phase_afternoon",
	TimeManager.Phase.EVENING: "phase_evening",
	TimeManager.Phase.NIGHT: "phase_night",
}


func _ready() -> void:
	TimeManager.phase_changed.connect(_on_phase_changed)
	TimeManager.day_changed.connect(_on_day_changed)
	LocalizationManager.language_changed.connect(_on_language_changed)
	_update_all()


func _process(_delta: float) -> void:
	var clock_text: String = TimeManager.get_clock_text()
	if clock_text != _last_clock_text:
		_last_clock_text = clock_text
		clock_label.text = clock_text


func _on_phase_changed(_new_phase: TimeManager.Phase) -> void:
	_update_day_label()


func _on_day_changed(_new_day: int) -> void:
	_update_day_label()


func _update_all() -> void:
	_update_day_label()
	clock_label.text = TimeManager.get_clock_text()


func _update_day_label() -> void:
	day_label.text = "%s %d - %s" % [
		LocalizationManager.text("day"),
		GameState.current_day,
		LocalizationManager.text(_phase_names[TimeManager.current_phase]),
	]


func _on_language_changed(_language_code: String) -> void:
	_update_all()
