# 밤 열차 승객 NPC — 대화 시 딸기잼 퀘스트를 트리거한다
class_name NightPassenger
extends NPC

const QUEST_ID: String = "quest_strawberry_jam"


# 대화 시작 후, 미수락·미완료 상태면 퀘스트를 시작한다
func interact() -> void:
	super.interact()
	if not QuestManager.is_quest_active(QUEST_ID) and not QuestManager.is_quest_completed(QUEST_ID):
		QuestManager.start_quest(QUEST_ID)
