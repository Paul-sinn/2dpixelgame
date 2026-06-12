extends Node
## 퀘스트 수락·진행·완료 상태를 관리하는 싱글톤 (Autoload)

# 퀘스트 시작 신호 (구독자: HUD, 토스트 UI 등)
signal quest_started(quest_id: String)

# 퀘스트 완료 신호 (구독자: HUD, 토스트 UI 등)
signal quest_completed(quest_id: String)

# 진행 중 퀘스트 {quest_id: {...}}
var active_quests: Dictionary = {}

# 완료된 퀘스트 ID 목록
var completed_quests: Array[String] = []


# 퀘스트 수락 (실제 로직은 Phase 5에서 구현)
func start_quest(quest_id: String) -> void:
	pass


# 퀘스트 완료 처리 (실제 로직은 Phase 5에서 구현)
func complete_quest(quest_id: String) -> void:
	pass
