extends Node
## 낮/밤 시간 단계를 관리하는 싱글톤 (Autoload)

# 시간 단계 변경 신호 (구독자: 월드, NPC 스포너 등)
signal phase_changed(new_phase: Phase)

# 날짜 변경 신호 (구독자: 저장 시스템, 퀘스트 등)
signal day_changed(new_day: int)

# 하루의 4단계 (실수형 시간 변수는 사용하지 않는다)
enum Phase { MORNING, AFTERNOON, EVENING, NIGHT }

# 단계별 한국어 이름
const PHASE_NAMES: Dictionary = {
	Phase.MORNING: "아침",
	Phase.AFTERNOON: "오후",
	Phase.EVENING: "저녁",
	Phase.NIGHT: "밤",
}

# 현재 시간 단계
var current_phase: Phase = Phase.MORNING

# 단계당 지속 시간 (초) — 테스트 시 조절 가능
var phase_duration: float = 120.0

# 현재 단계에서 경과한 시간 누적 (초)
var _timer: float = 0.0


func _process(delta: float) -> void:
	_timer += delta
	if _timer >= phase_duration:
		advance_phase()
		_timer = 0.0


# 다음 시간 단계로 전진. NIGHT 이후에는 다음 날 MORNING으로 전환
func advance_phase() -> void:
	if current_phase == Phase.NIGHT:
		GameState.current_day += 1
		day_changed.emit(GameState.current_day)
		current_phase = Phase.MORNING
	else:
		current_phase = (current_phase + 1) as Phase
	phase_changed.emit(current_phase)


# 현재 단계의 한국어 이름 반환
func get_phase_name() -> String:
	return PHASE_NAMES[current_phase]
