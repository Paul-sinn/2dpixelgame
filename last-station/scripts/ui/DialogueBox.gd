extends CanvasLayer

const PORTRAITS: Dictionary = {
	"old_man": preload("res://assets/ui/portraits/old_man.png"),
	"old_man_recipe": preload("res://assets/ui/portraits/old_man.png"),
	"stationmaster": preload("res://assets/ui/portraits/stationmaster.png"),
	"night_passenger_01": preload("res://assets/ui/portraits/night_passenger_01.png"),
	"night_passenger_01_complete": preload("res://assets/ui/portraits/night_passenger_01.png"),
	"player_after_passenger": preload("res://assets/ui/portraits/player.png"),
}

@onready var panel: PanelContainer = $Panel
@onready var portrait_frame: PanelContainer = $PortraitFrame
@onready var portrait_texture: TextureRect = $PortraitFrame/Margin/Portrait
@onready var name_label: Label = $Panel/Margin/VBox/NameLabel
@onready var text_label: RichTextLabel = $Panel/Margin/VBox/TextLabel
@onready var continue_label: Label = $Panel/Margin/VBox/ContinueLabel


func _ready() -> void:
	visible = false
	DialogueManager.register_dialogue_box(self)
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)


func show_dialogue(speaker_name: String, text: String, portrait_id: String = "") -> void:
	name_label.text = speaker_name
	text_label.text = text
	continue_label.text = LocalizationManager.text("press_e")
	_update_portrait(portrait_id)
	visible = true


func hide_dialogue() -> void:
	visible = false


func _on_dialogue_started(_npc_id: String) -> void:
	visible = true


func _on_dialogue_ended(_npc_id: String) -> void:
	hide_dialogue()


func _update_portrait(portrait_id: String) -> void:
	var portrait: Texture2D = PORTRAITS.get(portrait_id, null)
	if portrait == null:
		portrait_frame.visible = false
		panel.offset_left = 10.0
		return
	portrait_texture.texture = portrait
	portrait_frame.visible = true
	panel.offset_left = 58.0
