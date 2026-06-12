extends CanvasLayer

const OPENING_SCENE_PATH: String = "res://scenes/ui/Opening.tscn"

@onready var title_label: Label = $Panel/Margin/VBox/TitleLabel
@onready var subtitle_label: Label = $Panel/Margin/VBox/SubtitleLabel
@onready var play_button: Button = $Panel/Margin/VBox/ButtonRow/PlayButton
@onready var settings_button: Button = $Panel/Margin/VBox/ButtonRow/SettingsButton
@onready var settings_menu: CanvasLayer = $SettingsMenu


func _ready() -> void:
	play_button.pressed.connect(_on_play_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	LocalizationManager.language_changed.connect(_on_language_changed)
	_apply_language_text()


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file(OPENING_SCENE_PATH)


func _on_settings_pressed() -> void:
	settings_menu.show_settings()


func _on_language_changed(_language_code: String) -> void:
	_apply_language_text()


func _apply_language_text() -> void:
	title_label.text = LocalizationManager.text("menu_title")
	subtitle_label.text = LocalizationManager.text("menu_subtitle")
	play_button.text = LocalizationManager.text("menu_play")
	settings_button.text = LocalizationManager.text("menu_settings")
