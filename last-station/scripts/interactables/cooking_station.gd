class_name CookingStation
extends "res://scripts/interactables/interactable_base.gd"


func _ready() -> void:
	super()
	interactable_id = "cooking_station"
	prompt_text = "Press E to Cook"


func interact() -> void:
	super.interact()
	if not GameState.strawberry_jam_recipe_unlocked:
		DialogueManager.start_inline_dialogue("Kitchen", [LocalizationManager.text("kitchen_no_recipe")])
		return
	var strawberries: int = GameState.get_item_count("strawberries")
	var sugar: int = GameState.get_item_count("sugar")
	if strawberries < 3 or sugar < 1:
		DialogueManager.start_inline_dialogue("Kitchen", [
			LocalizationManager.text("kitchen_missing_1"),
			LocalizationManager.format("kitchen_missing_2", [strawberries, sugar]),
		])
		return
	GameState.consume_item("strawberries", 3)
	GameState.consume_item("sugar", 1)
	GameState.add_item("strawberry_jam", 1)
	GameState.set_strawberry_jam_quest_state("JAM_COOKED")
	if QuestManager.is_quest_active("strawberry_jam_01"):
		QuestManager.update_quest("strawberry_jam_01", "strawberry_jam", 1)
	else:
		QuestManager.quest_updated.emit("strawberry_jam_01")
	DialogueManager.start_inline_dialogue("Kitchen", [
		LocalizationManager.text("kitchen_cooked_1"),
		LocalizationManager.text("kitchen_cooked_2"),
	])
