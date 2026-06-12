# 밤 단계에만 열차를 표시하는 도착 연출 — TimeManager.phase_changed 구독
extends Node2D


func _ready() -> void:
	TimeManager.phase_changed.connect(_on_phase_changed)
	visible = GameState.train_arrived


func _process(_delta: float) -> void:
	visible = GameState.train_arrived and not GameState.passenger_departed


# 시간 단계 변경 시 열차 표시 여부 갱신
func _on_phase_changed(phase: TimeManager.Phase) -> void:
	if phase != TimeManager.Phase.NIGHT:
		GameState.train_arrived = false
		GameState.platform_lights_on = false
	visible = GameState.train_arrived
