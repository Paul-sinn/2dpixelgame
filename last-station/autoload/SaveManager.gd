extends Node
## user://save.json 저장/불러오기 싱글톤 (Autoload)

# 저장 파일 경로 (단일 파일)
const SAVE_PATH: String = "user://save.json"


# 게임 상태를 JSON으로 직렬화하여 저장 (실제 로직은 Phase 9에서 구현)
func save() -> void:
	pass


# 저장 파일을 읽어 게임 상태 복원 (실제 로직은 Phase 9에서 구현)
func load_game() -> void:
	pass


# 저장 파일 존재 여부 확인 (실제 로직은 Phase 9에서 구현)
func has_save() -> bool:
	return false
