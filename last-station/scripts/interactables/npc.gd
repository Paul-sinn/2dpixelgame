# NPC 기반 클래스 — 대화 가능한 마을 주민·밤 승객이 사용
class_name NPC
extends "res://scripts/interactables/interactable_base.gd"

# data/dialogues/{npc_id}.json 로드 시 사용하는 식별자
@export var npc_id: String = ""

# NPC 표시 이름
@export var display_name: String = ""

# 밤에만 등장하는 NPC (열차 승객) 여부
@export var is_night_only: bool = false


func _ready() -> void:
	super()
	interactable_id = npc_id
	prompt_text = "Press E to Talk"
	if is_night_only:
		TimeManager.phase_changed.connect(_on_phase_changed)
		visible = TimeManager.current_phase == TimeManager.Phase.NIGHT


# 상호작용 시 JSON 기반 대화 시작
func interact() -> void:
	super.interact()
	DialogueManager.start_dialogue(npc_id)


# 시간 단계 변경 시 밤 전용 NPC 표시 여부 갱신
func _on_phase_changed(phase: TimeManager.Phase) -> void:
	if is_night_only:
		visible = phase == TimeManager.Phase.NIGHT
