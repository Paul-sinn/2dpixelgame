extends Node
## JSON 대화 데이터 로드 및 대화 박스 제어 싱글톤 (Autoload)

# 대화 시작 신호 (구독자: 대화 박스 UI, 플레이어 입력 잠금 등)
signal dialogue_started(npc_id: String)

# 대화 종료 신호 (구독자: 대화 박스 UI, QuestManager 등)
signal dialogue_ended(npc_id: String)


# 대화 시작 — JSON 로드 + 대화 박스 표시 (실제 로직은 Phase 4에서 구현)
func start_dialogue(npc_id: String) -> void:
	pass


# 다음 대사로 진행 (실제 로직은 Phase 4에서 구현)
func next_line() -> void:
	pass


# data/dialogues/npc_id.json에서 대사 배열 로드 (실제 로직은 Phase 4에서 구현)
func _load_dialogue(npc_id: String) -> Array:
	return []
