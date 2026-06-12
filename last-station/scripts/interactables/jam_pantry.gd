class_name JamPantry
extends "res://scripts/interactables/interactable_base.gd"

const QUEST_ID: String = "strawberry_jam_01"

var _has_taken_sugar: bool = false


func _ready() -> void:
	super()
	interactable_id = "old_pantry"
	prompt_text = "Press E to Inspect"


func interact() -> void:
	super.interact()
	if _has_taken_sugar:
		DialogueManager.start_inline_dialogue("Pantry", [LocalizationManager.text("pantry_empty")])
		return
	_has_taken_sugar = true
	GameState.add_item("sugar", 1)
	DialogueManager.start_inline_dialogue("Pantry", [
		LocalizationManager.text("pantry_sugar_1"),
		LocalizationManager.text("pantry_sugar_2"),
	])
