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

# 단계당 지속 시간 (초) — 데모 테스트용 5분
var phase_duration: float = 300.0

# 현재 단계에서 경과한 시간 누적 (초)
var _timer: float = 0.0
var _debug_f8_was_down: bool = false
var _debug_f7_was_down: bool = false


func reset_for_new_game() -> void:
	current_phase = Phase.MORNING
	_timer = 0.0
	phase_changed.emit(current_phase)


func _process(delta: float) -> void:
	_timer += delta
	if _timer >= phase_duration:
		advance_phase()
		_timer = 0.0

	var f8_down: bool = Input.is_key_pressed(KEY_F8)
	if f8_down and not _debug_f8_was_down:
		_set_day_2_night_for_testing()
	_debug_f8_was_down = f8_down

	var f7_down: bool = Input.is_key_pressed(KEY_F7)
	if f7_down and not _debug_f7_was_down:
		GameState.add_item("strawberries", 3)
		GameState.add_item("sugar", 1)
	_debug_f7_was_down = f7_down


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


func is_daytime() -> bool:
	return current_phase != Phase.NIGHT


func is_night_shift() -> bool:
	return current_phase == Phase.NIGHT


func _set_day_2_night_for_testing() -> void:
	GameState.current_day = 2
	current_phase = Phase.NIGHT
	_timer = 0.0
	day_changed.emit(GameState.current_day)
	phase_changed.emit(current_phase)


func sleep_until_next_morning() -> void:
	GameState.current_day += 1
	current_phase = Phase.MORNING
	_timer = 0.0
	day_changed.emit(GameState.current_day)
	phase_changed.emit(current_phase)


func get_clock_text() -> String:
	var start_minute: int = _get_phase_start_minute(current_phase)
	var span_minutes: int = _get_phase_span_minutes(current_phase)
	var progress: float = clampf(_timer / phase_duration, 0.0, 1.0)
	var total_minutes: int = (start_minute + int(round(progress * span_minutes))) % 1440
	var hour: int = total_minutes / 60
	var minute: int = total_minutes % 60
	return "%02d:%02d" % [hour, minute]


func _get_phase_start_minute(phase: Phase) -> int:
	match phase:
		Phase.MORNING:
			return 6 * 60
		Phase.AFTERNOON:
			return 12 * 60
		Phase.EVENING:
			return 18 * 60
		Phase.NIGHT:
			return 20 * 60
	return 6 * 60


func _get_phase_span_minutes(phase: Phase) -> int:
	match phase:
		Phase.MORNING:
			return 6 * 60
		Phase.AFTERNOON:
			return 6 * 60
		Phase.EVENING:
			return 2 * 60
		Phase.NIGHT:
			return 10 * 60
	return 6 * 60
