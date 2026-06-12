# 상단 HUD — 현재 날짜·시간대와 수확한 딸기 개수 표시
extends CanvasLayer

@onready var day_label: Label = $TopBar/DayLabel
@onready var strawberry_label: Label = $TopBar/StrawberryLabel

# 딸기 카운터는 전용 신호가 없어 값이 바뀔 때만 레이블을 갱신한다
var _last_strawberry_count: int = -1


func _ready() -> void:
	TimeManager.phase_changed.connect(_on_phase_changed)
	TimeManager.day_changed.connect(_on_day_changed)
	_update_day_label()


func _process(_delta: float) -> void:
	if GameState.strawberry_count != _last_strawberry_count:
		_last_strawberry_count = GameState.strawberry_count
		strawberry_label.text = "🍓 %d" % _last_strawberry_count


func _on_phase_changed(_new_phase: TimeManager.Phase) -> void:
	_update_day_label()


func _on_day_changed(_new_day: int) -> void:
	_update_day_label()


func _update_day_label() -> void:
	day_label.text = "Day %d · %s" % [GameState.current_day, TimeManager.get_phase_name()]
