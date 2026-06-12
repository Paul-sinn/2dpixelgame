extends CharacterBody2D

# 픽셀/초 이동 속도 (320×180 해상도 기준)
var speed: float = 80.0


func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction.normalized() * speed
	move_and_slide()


func _process(_delta: float) -> void:
	GameState.player_position = global_position
