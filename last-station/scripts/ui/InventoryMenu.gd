extends CanvasLayer

@onready var title_label: Label = $Panel/TitleLabel
@onready var money_label: Label = $Panel/MoneyLabel
@onready var seeds_label: Label = $Panel/SeedsLabel
@onready var berries_label: Label = $Panel/BerriesLabel
@onready var sugar_label: Label = $Panel/SugarLabel
@onready var jam_label: Label = $Panel/JamLabel
@onready var hint_label: Label = $Panel/HintLabel

var _last_snapshot: String = ""


func _ready() -> void:
	add_to_group("gameplay_menu")
	visible = false
	LocalizationManager.language_changed.connect(_on_language_changed)
	_update_labels()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey:
		var key_event: InputEventKey = event as InputEventKey
		if key_event.pressed and not key_event.echo:
			if key_event.keycode == KEY_I or key_event.physical_keycode == KEY_I:
				_toggle()


func _process(_delta: float) -> void:
	if not visible:
		return
	var snapshot: String = _get_snapshot()
	if snapshot != _last_snapshot:
		_last_snapshot = snapshot
		_update_labels()


func close_menu() -> void:
	visible = false


func _toggle() -> void:
	if visible:
		close_menu()
		return
	get_tree().call_group("gameplay_menu", "close_menu")
	_last_snapshot = _get_snapshot()
	_update_labels()
	visible = true


func _update_labels() -> void:
	title_label.text = LocalizationManager.text("inventory_title")
	money_label.text = "%s: %d" % [LocalizationManager.text("inventory_money"), GameState.money]
	seeds_label.text = "%s x%d" % [LocalizationManager.text("item_strawberry_seeds"), GameState.get_item_count("strawberry_seeds")]
	berries_label.text = "%s x%d" % [LocalizationManager.text("item_strawberries"), GameState.get_item_count("strawberries")]
	sugar_label.text = "%s x%d" % [LocalizationManager.text("item_sugar"), GameState.get_item_count("sugar")]
	jam_label.text = "%s x%d" % [LocalizationManager.text("item_strawberry_jam"), GameState.get_item_count("strawberry_jam")]
	hint_label.text = "I"


func _get_snapshot() -> String:
	return "%d:%d:%d:%d:%d:%s" % [
		GameState.money,
		GameState.get_item_count("strawberry_seeds"),
		GameState.get_item_count("strawberries"),
		GameState.get_item_count("sugar"),
		GameState.get_item_count("strawberry_jam"),
		GameState.language_code,
	]


func _on_language_changed(_language_code: String) -> void:
	_last_snapshot = ""
	if visible:
		_update_labels()
