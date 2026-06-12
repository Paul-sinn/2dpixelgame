extends Node
## 전역 게임 변수를 보관하는 싱글톤 (Autoload)

# 현재 날짜 (1부터 시작)
var current_day: int = 1

# 저장용 플레이어 위치
var player_position: Vector2 = Vector2.ZERO

# 수확한 딸기 개수 (인벤토리 UI 도입 전 임시 카운터)
var strawberry_count: int = 0

# 수리된 건물 상태 (true = 수리 완료)
var repaired_buildings: Dictionary = {
	"greenhouse": false,
	"cafe": false,
	"guest_room": false,
}
