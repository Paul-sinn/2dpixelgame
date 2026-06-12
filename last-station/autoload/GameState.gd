extends Node
## 전역 게임 변수를 보관하는 싱글톤 (Autoload)

# 현재 날짜 (1부터 시작)
var current_day: int = 1

# 저장용 플레이어 위치
var player_position: Vector2 = Vector2.ZERO
var pending_world_spawn_position: Vector2 = Vector2.ZERO

# 수확한 딸기 개수 (인벤토리 UI 도입 전 임시 카운터)
var strawberry_count: int = 0

# 첫 퀘스트용 임시 아이템 플래그
var has_strawberry_jam: bool = false

var money: int = 0

var inventory: Dictionary = {
	"strawberry_seeds": 3,
	"strawberries": 0,
	"sugar": 0,
	"strawberry_jam": 0,
}

var strawberry_jam_quest_state: String = "NOT_STARTED"
var strawberry_jam_recipe_unlocked: bool = false

# 승객 퀘스트 완료 후 사라짐 처리
var passenger_departed: bool = false

var platform_lights_on: bool = false
var waiting_room_cleaned: bool = false
var logbook_checked: bool = false
var train_arrived: bool = false

# 데모 설정: "en" 또는 "ko"
var language_code: String = "en"

# 수리된 건물 상태 (true = 수리 완료)
var repaired_buildings: Dictionary = {
	"greenhouse": false,
	"cafe": false,
	"guest_room": false,
}


func reset_for_new_game() -> void:
	current_day = 1
	player_position = Vector2.ZERO
	pending_world_spawn_position = Vector2.ZERO
	strawberry_count = 0
	has_strawberry_jam = false
	money = 0
	inventory = {
		"strawberry_seeds": 3,
		"strawberries": 0,
		"sugar": 0,
		"strawberry_jam": 0,
	}
	strawberry_jam_quest_state = "NOT_STARTED"
	strawberry_jam_recipe_unlocked = false
	passenger_departed = false
	platform_lights_on = false
	waiting_room_cleaned = false
	logbook_checked = false
	train_arrived = false
	repaired_buildings = {
		"greenhouse": false,
		"cafe": false,
		"guest_room": false,
	}


func get_item_count(item_id: String) -> int:
	return int(inventory.get(item_id, 0))


func add_item(item_id: String, amount: int) -> void:
	inventory[item_id] = get_item_count(item_id) + amount
	_sync_legacy_item_flags()


func consume_item(item_id: String, amount: int) -> bool:
	if get_item_count(item_id) < amount:
		return false
	inventory[item_id] = get_item_count(item_id) - amount
	_sync_legacy_item_flags()
	return true


func set_strawberry_jam_quest_state(new_state: String) -> void:
	strawberry_jam_quest_state = new_state


func _sync_legacy_item_flags() -> void:
	strawberry_count = get_item_count("strawberries")
	has_strawberry_jam = get_item_count("strawberry_jam") > 0
