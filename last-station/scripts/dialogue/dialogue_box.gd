# 대화 박스 UI — 이름·텍스트 표시와 숨김만 담당 (대화 로직은 DialogueManager)
extends CanvasLayer

@onready var panel: Panel = $Panel
@onready var name_label: Label = $Panel/NameLabel
@onready var text_label: RichTextLabel = $Panel/TextLabel
@onready var continue_indicator: Label = $Panel/ContinueIndicator


func _ready() -> void:
	visible = false
	DialogueManager.register_dialogue_box(self)
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)


# 이름과 대화 텍스트를 설정하고 박스 표시
func show_dialogue(speaker_name: String, text: String, _portrait_id: String = "") -> void:
	name_label.text = speaker_name
	text_label.text = text
	visible = true


# 대화 박스 숨기기
func hide_dialogue() -> void:
	visible = false


func _on_dialogue_started(_npc_id: String) -> void:
	visible = true


func _on_dialogue_ended(_npc_id: String) -> void:
	hide_dialogue()
