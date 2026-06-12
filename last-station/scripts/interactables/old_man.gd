class_name OldMan
extends "res://scripts/interactables/npc.gd"

const QUEST_ID: String = "strawberry_jam_01"


func interact() -> void:
	if QuestManager.is_quest_active(QUEST_ID) and GameState.strawberry_jam_quest_state == "STARTED":
		GameState.strawberry_jam_recipe_unlocked = true
		GameState.set_strawberry_jam_quest_state("RECIPE_UNLOCKED")
		QuestManager.quest_updated.emit(QUEST_ID)
		DialogueManager.start_dialogue("old_man_recipe")
		return
	super.interact()
