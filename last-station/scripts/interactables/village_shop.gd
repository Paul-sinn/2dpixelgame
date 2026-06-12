class_name VillageShop
extends "res://scripts/interactables/interactable_base.gd"

const STRAWBERRY_PRICE: int = 20


func _ready() -> void:
	super()
	interactable_id = "village_shop"
	prompt_text = "Press E to Buy"


func interact() -> void:
	super.interact()
	if GameState.money < STRAWBERRY_PRICE:
		DialogueManager.start_inline_dialogue("Village Shop", [LocalizationManager.text("shop_no_money")])
		return
	GameState.money -= STRAWBERRY_PRICE
	GameState.add_item("strawberries", 1)
	DialogueManager.start_inline_dialogue("Village Shop", [LocalizationManager.text("shop_bought")])
