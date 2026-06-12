class_name DutyObject
extends "res://scripts/interactables/interactable_base.gd"

@export var duty_id: String = "platform_lights"


func _ready() -> void:
	super()
	prompt_text = "Press E to Inspect"


func interact() -> void:
	super.interact()
	match duty_id:
		"platform_lights":
			GameState.platform_lights_on = true
			DialogueManager.start_inline_dialogue("Platform Lights", [
				LocalizationManager.text("duty_lights_1"),
				LocalizationManager.text("duty_lights_2"),
			])
			if GameState.current_day >= 2 and TimeManager.is_night_shift():
				GameState.train_arrived = true
		"waiting_room":
			GameState.waiting_room_cleaned = true
			DialogueManager.start_inline_dialogue("Waiting Room", [LocalizationManager.text("duty_waiting_room")])
		"logbook":
			GameState.logbook_checked = true
			DialogueManager.start_inline_dialogue("Station Logbook", [LocalizationManager.text("duty_logbook")])
