extends CanvasLayer

const WORLD_SCENE_PATH: String = "res://scenes/world/World.tscn"

@onready var title_label: Label = $Panel/Margin/VBox/TitleLabel
@onready var body_label: RichTextLabel = $Panel/Margin/VBox/BodyLabel
@onready var hint_label: Label = $Panel/Margin/VBox/HintLabel

var _current_slide: int = 0
var _slides_by_language: Dictionary = {
	"en": [
		{"title": "Last Station", "body": "Another rejection email. Another quiet walk home.\nThe city lights felt farther away than ever."},
		{"title": "Night Station Worker Wanted", "body": "Work hours: 8:00 PM - 5:00 AM\nRoom and board provided\nNo experience required\nImmediate hire"},
		{"title": "A Strange Pull", "body": "You could not explain why, but the posting stayed in your mind.\nBy morning, you had accepted the job."},
		{"title": "Day 1", "body": "The countryside station is smaller than you imagined.\nThe air smells like dust, rain, and old wood."},
	],
	"ko": [
		{"title": "마지막 정거장", "body": "또 하나의 불합격 메일.\n집으로 돌아가는 길은 오늘도 조용했다."},
		{"title": "야간 역무원 모집", "body": "근무 시간: 20:00 ~ 05:00\n숙식 제공\n경력 무관\n즉시 채용"},
		{"title": "이상한 끌림", "body": "왜인지 알 수 없었지만, 그 공고가 계속 마음에 남았다.\n다음 날 아침, 당신은 그 일을 받아들였다."},
		{"title": "1일차", "body": "시골 역은 생각보다 작았다.\n공기에는 먼지와 비, 오래된 나무 냄새가 섞여 있었다."},
	],
}


func _ready() -> void:
	GameState.reset_for_new_game()
	QuestManager.reset_for_new_game()
	TimeManager.reset_for_new_game()
	_show_current_slide()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") or event.is_action_pressed("ui_accept"):
		_advance()


func _advance() -> void:
	_current_slide += 1
	if _current_slide >= _get_slides().size():
		get_tree().change_scene_to_file(WORLD_SCENE_PATH)
		return
	_show_current_slide()


func _show_current_slide() -> void:
	var slide: Dictionary = _get_slides()[_current_slide]
	title_label.text = slide.get("title", "")
	body_label.text = slide.get("body", "")
	hint_label.text = LocalizationManager.text("press_e")


func _get_slides() -> Array:
	return _slides_by_language.get(GameState.language_code, _slides_by_language["en"])
