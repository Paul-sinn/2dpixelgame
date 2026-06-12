# 밤 열차 승객 NPC — 대화 시 딸기잼 퀘스트를 트리거한다
class_name NightPassenger
extends "res://scripts/interactables/npc.gd"

const QUEST_ID: String = "strawberry_jam_01"

var _waiting_for_departure: bool = false


# 대화 시작 후, 미수락·미완료 상태면 퀘스트를 시작한다
func interact() -> void:
	if GameState.passenger_departed:
		return
	if not GameState.train_arrived:
		DialogueManager.start_inline_dialogue("Platform", [LocalizationManager.text("platform_quiet")])
		return
	if QuestManager.is_quest_active(QUEST_ID) and GameState.get_item_count("strawberry_jam") > 0:
		GameState.consume_item("strawberry_jam", 1)
		QuestManager.update_quest(QUEST_ID, "strawberry_jam_delivered", 1)
		GameState.set_strawberry_jam_quest_state("COMPLETED")
		_waiting_for_departure = true
		DialogueManager.start_dialogue("night_passenger_01_complete")
		return
	super.interact()
	if not QuestManager.is_quest_active(QUEST_ID) and not QuestManager.is_quest_completed(QUEST_ID):
		GameState.set_strawberry_jam_quest_state("STARTED")
		QuestManager.start_quest(QUEST_ID)


func _ready() -> void:
	super()
	visible = TimeManager.is_night_shift() and GameState.train_arrived and not GameState.passenger_departed
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	QuestManager.quest_completed.connect(_on_quest_completed)


func _process(_delta: float) -> void:
	if GameState.passenger_departed:
		visible = false
	elif TimeManager.is_night_shift():
		visible = GameState.train_arrived
	else:
		visible = false


func _on_quest_completed(quest_id: String) -> void:
	if quest_id == QUEST_ID:
		_waiting_for_departure = true


func _on_dialogue_ended(npc_id: String) -> void:
	if not _waiting_for_departure or npc_id != "night_passenger_01_complete":
		return
	_waiting_for_departure = false
	GameState.passenger_departed = true
	_fade_and_leave()


func _fade_and_leave() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.8)
	tween.tween_callback(_after_departure)


func _after_departure() -> void:
	visible = false
	DialogueManager.start_dialogue("player_after_passenger")


func _on_phase_changed(phase: TimeManager.Phase) -> void:
	if GameState.passenger_departed:
		visible = false
		return
	visible = phase == TimeManager.Phase.NIGHT and GameState.train_arrived
