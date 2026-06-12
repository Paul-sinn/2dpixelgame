# 밤 단계에만 열차를 표시하는 도착 연출 — TimeManager.phase_changed 구독
extends Node2D


func _ready() -> void:
	TimeManager.phase_changed.connect(_on_phase_changed)
	visible = TimeManager.current_phase == TimeManager.Phase.NIGHT


# 시간 단계 변경 시 열차 표시 여부 갱신
func _on_phase_changed(phase: TimeManager.Phase) -> void:
	visible = phase == TimeManager.Phase.NIGHT
