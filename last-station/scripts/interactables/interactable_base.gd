# 모든 상호작용 오브젝트가 상속하는 기반 클래스
class_name InteractableBase
extends Area2D

# 상호작용 발생 신호 (구독자: DialogueManager 연결 씬 등)
signal interacted(id: String)

# JSON 데이터 로드 시 사용하는 식별자
@export var interactable_id: String = ""

# 플레이어가 상호작용 범위 안에 있는지 여부
var is_player_nearby: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


# 플레이어 진입 감지
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		is_player_nearby = true


# 플레이어 이탈 감지
func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		is_player_nearby = false


# 하위 클래스에서 override할 가상 함수
func interact() -> void:
	interacted.emit(interactable_id)
