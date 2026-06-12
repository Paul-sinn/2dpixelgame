extends Node2D

@onready var player: Node2D = $Player


func _ready() -> void:
	if GameState.pending_world_spawn_position != Vector2.ZERO:
		player.global_position = GameState.pending_world_spawn_position
		GameState.pending_world_spawn_position = Vector2.ZERO
