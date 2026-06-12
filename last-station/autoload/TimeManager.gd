extends Node
## 낮/밤 시간 단계를 관리하는 싱글톤 (Autoload)

# 시간 단계 변경 신호 (구독자: 월드, NPC 스포너 등)
signal phase_changed(new_phase: Phase)

# 날짜 변경 신호 (구독자: 저장 시스템, 퀘스트 등)
signal day_changed(new_day: int)

# 하루의 4단계 (실수형 시간 변수는 사용하지 않는다)
enum Phase { MORNING, AFTERNOON, EVENING, NIGHT }

# 현재 시간 단계
var current_phase: Phase = Phase.MORNING


# 다음 시간 단계로 전진 (실제 로직은 Phase 3에서 구현)
func advance_phase() -> void:
	pass
