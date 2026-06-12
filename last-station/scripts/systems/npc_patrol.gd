extends Node

@export var target_path: NodePath
@export var speed: float = 18.0
@export var wait_time: float = 0.8

var _target: Node2D = null
var _points: Array[Vector2] = []
var _current_index: int = 0
var _wait_timer: float = 0.0


func _ready() -> void:
	_target = get_node_or_null(target_path) as Node2D
	for child: Node in get_children():
		if child is Marker2D:
			_points.append((child as Marker2D).global_position)


func _process(delta: float) -> void:
	if _target == null or _points.is_empty() or DialogueManager.is_active():
		return
	if _wait_timer > 0.0:
		_wait_timer -= delta
		return
	var destination: Vector2 = _points[_current_index]
	_target.global_position = _target.global_position.move_toward(destination, speed * delta)
	if _target.global_position.distance_to(destination) < 1.0:
		_current_index = (_current_index + 1) % _points.size()
		_wait_timer = wait_time
