# 모든 상호작용 오브젝트가 상속하는 기반 클래스
class_name InteractableBase
extends Area2D

# 상호작용 발생 신호 (구독자: DialogueManager 연결 씬 등)
signal interacted(id: String)

# JSON 데이터 로드 시 사용하는 식별자
@export var interactable_id: String = ""

# 접근 시 표시할 안내 문구
@export var prompt_text: String = "Press E to Inspect"

# 플레이어가 상호작용 범위 안에 있는지 여부
var is_player_nearby: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


# 플레이어 진입 감지
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		is_player_nearby = true
		_set_prompt_visible(true)


# 플레이어 이탈 감지
func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		is_player_nearby = false
		_set_prompt_visible(false)


# 하위 클래스에서 override할 가상 함수
func interact() -> void:
	interacted.emit(interactable_id)


func _set_prompt_visible(should_show: bool) -> void:
	var prompt: Node = get_node_or_null("InteractionPrompt")
	if prompt == null:
		return
	if should_show and prompt.has_method("show_prompt"):
		prompt.show_prompt(LocalizationManager.prompt(prompt_text))
	elif not should_show and prompt.has_method("hide_prompt"):
		prompt.hide_prompt()
