extends CanvasLayer

@onready var title_label: Label = $Dim/Panel/Margin/VBox/TitleLabel
@onready var tab_container: TabContainer = $Dim/Panel/Margin/VBox/TabContainer
@onready var language_label: Label = $Dim/Panel/Margin/VBox/TabContainer/Language/Margin/VBox/LanguageLabel
@onready var language_options: OptionButton = $Dim/Panel/Margin/VBox/TabContainer/Language/Margin/VBox/LanguageOptions
@onready var close_button: Button = $Dim/Panel/Margin/VBox/CloseButton


func _ready() -> void:
	visible = false
	process_mode = Node.PROCESS_MODE_ALWAYS
	language_options.clear()
	language_options.add_item("English")
	language_options.add_item("한국어")
	language_options.item_selected.connect(_on_language_selected)
	close_button.pressed.connect(hide_settings)
	_sync_language_selection()
	_apply_language_text()


func _unhandled_input(event: InputEvent) -> void:
	var is_escape: bool = event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE
	if event.is_action_pressed("ui_cancel") or is_escape:
		toggle_settings()
		get_viewport().set_input_as_handled()


func toggle_settings() -> void:
	if visible:
		hide_settings()
	else:
		show_settings()


func show_settings() -> void:
	visible = true
	get_tree().paused = true


func hide_settings() -> void:
	visible = false
	get_tree().paused = false


func _on_language_selected(index: int) -> void:
	LocalizationManager.set_language("ko" if index == 1 else "en")
	_apply_language_text()


func _sync_language_selection() -> void:
	language_options.select(1 if GameState.language_code == "ko" else 0)


func _apply_language_text() -> void:
	title_label.text = LocalizationManager.text("settings_title")
	tab_container.set_tab_title(0, LocalizationManager.text("settings_language"))
	language_label.text = LocalizationManager.text("settings_language")
	close_button.text = LocalizationManager.text("settings_close")
