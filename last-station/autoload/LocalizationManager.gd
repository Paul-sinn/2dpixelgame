extends Node

signal language_changed(language_code: String)

const TEXT: Dictionary = {
	"en": {
		"menu_title": "Last Station",
		"menu_subtitle": "A quiet station waits at the end of the line.",
		"menu_play": "Play",
		"menu_settings": "Settings",
		"settings_title": "Settings",
		"settings_language": "Language",
		"settings_close": "Close",
		"press_e": "Press E",
		"day": "Day",
		"phase_morning": "Morning",
		"phase_afternoon": "Afternoon",
		"phase_evening": "Evening",
		"phase_night": "Night",
		"task_complete": "Task: Quest complete",
		"task_return_passenger": "Task: Return to the passenger",
		"task_grow": "Task: Grow and harvest strawberries",
		"task_sugar": "Task: Find sugar in your lodging",
		"task_cook": "Task: Cook Strawberry Jam",
		"task_old_man": "Task: Ask the Old Man about jam",
		"task_lights": "Task: Turn on platform lights",
		"task_wait_train": "Task: Wait for the night train",
		"task_talk_passenger": "Task: Talk to the passenger",
		"task_farm": "Task: Plant and water strawberries",
		"task_prepare": "Task: Prepare for night shift",
		"inventory": "Coins %d | Seeds %d | Berry %d | Sugar %d | Jam %d",
		"inventory_title": "Inventory",
		"inventory_money": "Coins",
		"item_strawberry_seeds": "Strawberry Seeds",
		"item_strawberries": "Strawberries",
		"item_sugar": "Sugar",
		"item_strawberry_jam": "Strawberry Jam",
		"quest_log_title": "Quest Log",
		"quest_log_hint": "Press Q to close",
		"quest_status_none": "No active quest",
		"quest_status_active": "In Progress",
		"quest_status_complete": "Complete",
		"quest_objective_label": "Objective",
		"quest_started": "Quest Started: %s",
		"quest_updated": "Quest Updated: %s",
		"quest_complete": "Quest Complete",
		"quest_strawberry_title": "A Taste From Long Ago",
		"soil_no_seeds": "You do not have any strawberry seeds.",
		"soil_planted": "You planted strawberry seeds.",
		"soil_harvest": "You harvested Strawberries x3.",
		"soil_too_dark": "It is too dark to farm now.",
		"soil_watered": "You watered the strawberry plant.",
		"soil_damp": "The soil is already damp today.",
		"pantry_empty": "The pantry is empty now.",
		"pantry_sugar_1": "There is a small bag of sugar left in the pantry.",
		"pantry_sugar_2": "You got Sugar x1.",
		"kitchen_no_recipe": "You do not know a recipe to cook yet.",
		"kitchen_missing_1": "Strawberry Jam needs 3 Strawberries and 1 Sugar.",
		"kitchen_missing_2": "You have %d Strawberries and %d Sugar.",
		"kitchen_cooked_1": "You cooked Strawberry Jam.",
		"kitchen_cooked_2": "The sweet smell fills the little room.",
		"duty_lights_1": "Platform lights turned on.",
		"duty_lights_2": "A distant whistle echoes through the fog...",
		"duty_waiting_room": "The waiting room has been cleaned.",
		"duty_logbook": "Station log checked.",
		"shop_no_money": "You do not have enough money.",
		"shop_bought": "You bought Strawberry x1.",
		"platform_quiet": "The platform is quiet. No train has arrived yet.",
		"door_enter": "You step inside your lodging.",
		"door_exit": "You step outside.",
		"bed_sleep": "You rest until morning.",
		"bed_too_early": "You are not tired enough to sleep yet.",
		"prompt_talk": "Press E to Talk",
		"prompt_inspect": "Press E to Inspect",
		"prompt_cook": "Press E to Cook",
		"prompt_buy": "Press E to Buy",
		"prompt_plant": "Press E to Plant",
		"prompt_water": "Press E to Water",
		"prompt_enter": "Press E to Enter",
		"prompt_exit": "Press E to Exit",
		"prompt_sleep": "Press E to Sleep",
		"speaker_soil": "Soil Plot",
		"speaker_pantry": "Pantry",
		"speaker_kitchen": "Kitchen",
		"speaker_platform_lights": "Platform Lights",
		"speaker_waiting_room": "Waiting Room",
		"speaker_logbook": "Station Logbook",
		"speaker_shop": "Village Shop",
		"speaker_platform": "Platform",
	},
	"ko": {
		"menu_title": "마지막 정거장",
		"menu_subtitle": "선로 끝, 조용한 역이 당신을 기다립니다.",
		"menu_play": "플레이",
		"menu_settings": "설정",
		"settings_title": "설정",
		"settings_language": "언어",
		"settings_close": "닫기",
		"press_e": "E 누르기",
		"day": "Day",
		"phase_morning": "아침",
		"phase_afternoon": "오후",
		"phase_evening": "저녁",
		"phase_night": "밤",
		"task_complete": "할 일: 퀘스트 완료",
		"task_return_passenger": "할 일: 승객에게 돌아가기",
		"task_grow": "할 일: 딸기를 키우고 수확하기",
		"task_sugar": "할 일: 숙소에서 설탕 찾기",
		"task_cook": "할 일: 딸기잼 만들기",
		"task_old_man": "할 일: 노인에게 딸기잼 물어보기",
		"task_lights": "할 일: 플랫폼 조명 켜기",
		"task_wait_train": "할 일: 밤 열차 기다리기",
		"task_talk_passenger": "할 일: 승객과 대화하기",
		"task_farm": "할 일: 딸기 씨앗 심고 물 주기",
		"task_prepare": "할 일: 야간 근무 준비하기",
		"inventory": "돈 %d | 씨앗 %d | 딸기 %d | 설탕 %d | 잼 %d",
		"inventory_title": "가방",
		"inventory_money": "동전",
		"item_strawberry_seeds": "딸기 씨앗",
		"item_strawberries": "딸기",
		"item_sugar": "설탕",
		"item_strawberry_jam": "딸기잼",
		"quest_log_title": "퀘스트",
		"quest_log_hint": "Q로 닫기",
		"quest_status_none": "진행 중인 퀘스트 없음",
		"quest_status_active": "진행 중",
		"quest_status_complete": "완료",
		"quest_objective_label": "목표",
		"quest_started": "퀘스트 시작: %s",
		"quest_updated": "퀘스트 갱신: %s",
		"quest_complete": "퀘스트 완료",
		"quest_strawberry_title": "오래전의 맛",
		"soil_no_seeds": "딸기 씨앗이 없습니다.",
		"soil_planted": "딸기 씨앗을 심었습니다.",
		"soil_harvest": "딸기 3개를 수확했습니다.",
		"soil_too_dark": "너무 어두워서 농사를 지을 수 없습니다.",
		"soil_watered": "딸기 모종에 물을 주었습니다.",
		"soil_damp": "오늘은 이미 흙이 충분히 젖어 있습니다.",
		"pantry_empty": "팬트리는 이제 비어 있습니다.",
		"pantry_sugar_1": "팬트리 안에 작은 설탕 봉지가 남아 있습니다.",
		"pantry_sugar_2": "설탕 x1을 얻었습니다.",
		"kitchen_no_recipe": "아직 만들 줄 아는 요리법이 없습니다.",
		"kitchen_missing_1": "딸기잼에는 딸기 3개와 설탕 1개가 필요합니다.",
		"kitchen_missing_2": "현재 딸기 %d개, 설탕 %d개를 가지고 있습니다.",
		"kitchen_cooked_1": "딸기잼을 만들었습니다.",
		"kitchen_cooked_2": "작은 방 안에 달콤한 향이 퍼집니다.",
		"duty_lights_1": "플랫폼 조명을 켰습니다.",
		"duty_lights_2": "안개 너머로 먼 기적 소리가 울립니다...",
		"duty_waiting_room": "대합실을 청소했습니다.",
		"duty_logbook": "역무 일지를 확인했습니다.",
		"shop_no_money": "돈이 부족합니다.",
		"shop_bought": "딸기 x1을 샀습니다.",
		"platform_quiet": "플랫폼은 조용합니다. 아직 도착한 열차가 없습니다.",
		"door_enter": "숙소 안으로 들어갑니다.",
		"door_exit": "밖으로 나갑니다.",
		"bed_sleep": "아침까지 푹 쉬었습니다.",
		"bed_too_early": "아직 잠들 만큼 피곤하지 않습니다.",
		"prompt_talk": "E로 대화",
		"prompt_inspect": "E로 살펴보기",
		"prompt_cook": "E로 요리",
		"prompt_buy": "E로 구매",
		"prompt_plant": "E로 심기",
		"prompt_water": "E로 물주기",
		"prompt_enter": "E로 들어가기",
		"prompt_exit": "E로 나가기",
		"prompt_sleep": "E로 자기",
		"speaker_soil": "밭",
		"speaker_pantry": "팬트리",
		"speaker_kitchen": "부엌",
		"speaker_platform_lights": "플랫폼 조명",
		"speaker_waiting_room": "대합실",
		"speaker_logbook": "역무 일지",
		"speaker_shop": "마을 상점",
		"speaker_platform": "플랫폼",
	},
}


func set_language(language_code: String) -> void:
	GameState.language_code = language_code
	language_changed.emit(language_code)


func text(key: String) -> String:
	var language: String = GameState.language_code
	var table: Dictionary = TEXT.get(language, TEXT["en"])
	return table.get(key, TEXT["en"].get(key, key))


func format(key: String, values: Array) -> String:
	return text(key) % values


func prompt(source_text: String) -> String:
	match source_text:
		"Press E to Talk":
			return text("prompt_talk")
		"Press E to Inspect":
			return text("prompt_inspect")
		"Press E to Cook":
			return text("prompt_cook")
		"Press E to Buy":
			return text("prompt_buy")
		"Press E to Plant":
			return text("prompt_plant")
		"Press E to Water":
			return text("prompt_water")
		"Press E to Enter":
			return text("prompt_enter")
		"Press E to Exit":
			return text("prompt_exit")
		"Press E to Sleep":
			return text("prompt_sleep")
	return source_text


func speaker(source_text: String) -> String:
	match source_text:
		"Soil Plot":
			return text("speaker_soil")
		"Pantry":
			return text("speaker_pantry")
		"Kitchen":
			return text("speaker_kitchen")
		"Platform Lights":
			return text("speaker_platform_lights")
		"Waiting Room":
			return text("speaker_waiting_room")
		"Station Logbook":
			return text("speaker_logbook")
		"Village Shop":
			return text("speaker_shop")
		"Platform":
			return text("speaker_platform")
	return source_text
