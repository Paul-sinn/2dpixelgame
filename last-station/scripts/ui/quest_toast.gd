# 퀘스트 알림 토스트 — 우상단에 시작/완료 메시지를 띄우고 페이드아웃
extends CanvasLayer

const FADE_IN_DURATION: float = 0.2
const DISPLAY_DURATION: float = 2.0
const FADE_OUT_DURATION: float = 0.3

# UI_GUIDE 시맨틱 색상 — 주 텍스트 / 퀘스트 완료
const COLOR_NEW: Color = Color("#2E1A0E")
const COLOR_COMPLETE: Color = Color("#5DBB63")

@onready var panel: Panel = $Panel
@onready var icon_label: Label = $Panel/IconLabel
@onready var message_label: Label = $Panel/MessageLabel

var _tween: Tween = null


func _ready() -> void:
	visible = false
	QuestManager.quest_started.connect(show_new_quest)
	QuestManager.quest_completed.connect(show_quest_complete)


func show_new_quest(quest_id: String) -> void:
	_show_toast("✦", "새 퀘스트: " + _get_quest_title(quest_id), COLOR_NEW)


func show_quest_complete(_quest_id: String) -> void:
	_show_toast("✔", "퀘스트 완료!", COLOR_COMPLETE)


# 토스트는 동시에 1개만 — 진행 중인 tween을 끊고 새 메시지로 교체
func _show_toast(icon: String, message: String, color: Color) -> void:
	if _tween != null and _tween.is_valid():
		_tween.kill()
	icon_label.text = icon
	icon_label.add_theme_color_override("font_color", color)
	message_label.text = message
	message_label.add_theme_color_override("font_color", color)
	panel.modulate.a = 0.0
	visible = true
	_tween = create_tween()
	_tween.tween_property(panel, "modulate:a", 1.0, FADE_IN_DURATION)
	_tween.tween_interval(DISPLAY_DURATION)
	_tween.tween_property(panel, "modulate:a", 0.0, FADE_OUT_DURATION)
	_tween.tween_callback(hide)


# QuestManager에 로드된 퀘스트 JSON에서 제목을 가져온다
func _get_quest_title(quest_id: String) -> String:
	if QuestManager.active_quests.has(quest_id):
		var quest_data: Dictionary = QuestManager.active_quests[quest_id]["data"]
		return quest_data.get("title", quest_id)
	return quest_id
