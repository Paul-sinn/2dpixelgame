# 시간 단계에 따라 화면 색조를 바꾸는 오버레이 — TimeManager.phase_changed 구독
extends CanvasLayer

# 단계 전환 시 색상 보간 시간 (초)
const TRANSITION_DURATION: float = 2.0

# TimeManager.Phase → 오버레이 색상 (UI_GUIDE.md 팔레트 기준)
var phase_colors: Dictionary = {
	TimeManager.Phase.MORNING: Color(1.0, 0.95, 0.8, 0.0),
	TimeManager.Phase.AFTERNOON: Color(1.0, 0.95, 0.8, 0.0),
	TimeManager.Phase.EVENING: Color(1.0, 0.6, 0.2, 0.15),
	TimeManager.Phase.NIGHT: Color(0.05, 0.07, 0.15, 0.55),
}

@onready var color_rect: ColorRect = $ColorRect

var _tween: Tween


func _ready() -> void:
	TimeManager.phase_changed.connect(_on_phase_changed)
	color_rect.color = phase_colors[TimeManager.current_phase]


# 단계 변경 시 2초 동안 색상 전환 (TimeManager.Phase 값을 int로 수신)
func _on_phase_changed(new_phase: int) -> void:
	if _tween and _tween.is_valid():
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(color_rect, "color", phase_colors[new_phase], TRANSITION_DURATION)
