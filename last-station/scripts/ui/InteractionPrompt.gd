extends Control

@export var prompt_text: String = "Press E to Inspect"

@onready var label: Label = $Panel/Margin/Label


func _ready() -> void:
	label.text = LocalizationManager.prompt(prompt_text)
	visible = false


func show_prompt(text: String = "") -> void:
	if not text.is_empty():
		label.text = text
	visible = true


func hide_prompt() -> void:
	visible = false
