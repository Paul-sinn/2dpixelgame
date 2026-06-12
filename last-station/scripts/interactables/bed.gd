class_name Bed
extends "res://scripts/interactables/interactable_base.gd"


func _ready() -> void:
	super()
	prompt_text = "Press E to Sleep"


func interact() -> void:
	super.interact()
	if TimeManager.current_phase == TimeManager.Phase.MORNING:
		DialogueManager.start_inline_dialogue("Bed", [LocalizationManager.text("bed_too_early")])
		return
	TimeManager.sleep_until_next_morning()
	DialogueManager.start_inline_dialogue("Bed", [LocalizationManager.text("bed_sleep")])
