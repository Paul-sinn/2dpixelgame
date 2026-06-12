class_name SceneDoor
extends "res://scripts/interactables/interactable_base.gd"

@export_file("*.tscn") var target_scene: String = ""
@export var entry_message_key: String = "door_enter"
@export var world_spawn_position: Vector2 = Vector2.ZERO


func _ready() -> void:
	super()
	prompt_text = "Press E to Enter"


func interact() -> void:
	super.interact()
	if target_scene.is_empty():
		return
	if world_spawn_position != Vector2.ZERO:
		GameState.pending_world_spawn_position = world_spawn_position
	get_tree().change_scene_to_file(target_scene)
