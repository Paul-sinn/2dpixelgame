extends CharacterBody2D

# 픽셀/초 이동 속도 (320×180 해상도 기준)
var speed: float = 80.0

# 현재 범위 내 상호작용 오브젝트
var current_interactable: Area2D = null

@onready var interaction_area: Area2D = $InteractionArea


func _ready() -> void:
	interaction_area.area_entered.connect(_on_interaction_area_area_entered)
	interaction_area.area_exited.connect(_on_interaction_area_area_exited)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and DialogueManager.is_active():
		DialogueManager.next_line()
	elif event.is_action_pressed("interact") and current_interactable != null:
		current_interactable.interact()


func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction.normalized() * speed
	move_and_slide()


func _process(_delta: float) -> void:
	GameState.player_position = global_position


# InteractionArea에 InteractableBase 진입 시 대상으로 등록
func _on_interaction_area_area_entered(area: Area2D) -> void:
	if area.has_method("interact"):
		current_interactable = area


# 범위 이탈 시 대상 해제
func _on_interaction_area_area_exited(area: Area2D) -> void:
	if area == current_interactable:
		current_interactable = null
