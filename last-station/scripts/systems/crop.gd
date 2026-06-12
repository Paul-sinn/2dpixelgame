# 농작물 성장·수확 상호작용 오브젝트
class_name Crop
extends "res://scripts/interactables/interactable_base.gd"

# 성장 단계별 표시 색상 (임시 — 추후 스프라이트로 교체)
const STAGE_COLORS: Array[Color] = [
	Color("#8B5E3C"),  # 0: 씨앗
	Color("#4A7C34"),  # 1: 새싹
	Color("#FFB3C1"),  # 2: 꽃
	Color("#E8342A"),  # 3: 수확 가능
]

# 물 준 날 표시용 틴트 (살짝 푸르게)
const WATERED_TINT: Color = Color(0.7, 0.85, 1.0)

# crops.json의 작물 식별자
@export var crop_id: String = "strawberry"

# 0: 씨앗, 1: 새싹, 2: 꽃, 3: 수확 가능
var growth_stage: int = -1

# 오늘 물을 줬는지 여부 (날짜가 바뀔 때 초기화)
var is_watered: bool = false
var watered_days: int = 0

var max_stage: int = 3

@onready var _sprite: CanvasItem = $Visual


func _ready() -> void:
	super()
	prompt_text = "Press E to Plant"
	TimeManager.day_changed.connect(_on_day_changed)
	_update_visual()


# 물을 준 날에만 하루 한 단계씩 성장
func _on_day_changed(_new_day: int) -> void:
	is_watered = false
	_update_visual()


func water() -> void:
	if growth_stage < 0:
		return
	is_watered = true
	watered_days += 1
	growth_stage = mini(watered_days + 1, max_stage)
	_update_visual()


func plant() -> void:
	if growth_stage >= 0:
		return
	if not GameState.consume_item("strawberry_seeds", 1):
		DialogueManager.start_inline_dialogue("Soil Plot", [LocalizationManager.text("soil_no_seeds")])
		return
	growth_stage = 0
	watered_days = 0
	is_watered = false
	prompt_text = "Press E to Water"
	DialogueManager.start_inline_dialogue("Soil Plot", [LocalizationManager.text("soil_planted")])
	_update_visual()


# 수확 가능 단계가 아니면 false. 성공 시 카운터 증가 후 씨앗으로 리셋
func harvest() -> bool:
	if growth_stage < max_stage:
		return false
	GameState.add_item("strawberries", 3)
	growth_stage = -1
	watered_days = 0
	is_watered = false
	prompt_text = "Press E to Plant"
	DialogueManager.start_inline_dialogue("Soil Plot", [LocalizationManager.text("soil_harvest")])
	_update_visual()
	return true


func interact() -> void:
	if TimeManager.is_night_shift():
		DialogueManager.start_inline_dialogue("Soil Plot", [LocalizationManager.text("soil_too_dark")])
	elif growth_stage < 0:
		plant()
	elif growth_stage >= max_stage:
		harvest()
	elif not is_watered:
		water()
		DialogueManager.start_inline_dialogue("Soil Plot", [LocalizationManager.text("soil_watered")])
	else:
		DialogueManager.start_inline_dialogue("Soil Plot", [LocalizationManager.text("soil_damp")])
	super()


func _update_visual() -> void:
	if growth_stage < 0:
		_sprite.modulate = Color("#5A3A21")
		return
	var color: Color = STAGE_COLORS[growth_stage]
	if is_watered:
		color *= WATERED_TINT
	_sprite.modulate = color
