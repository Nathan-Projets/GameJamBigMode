extends Node3D

@onready var hud_quests = $HUD_Quests

func _on_citizen_citizen_arrived_parlor(citizen_quest: Quest):
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	$Player.lock()
	hud_quests.add_quest(citizen_quest)
	hud_quests.show()

func _on_hud_quests_choice_decided(choice: Choice):
	$Player.unlock()
	hud_quests.hide()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	var actual_citizen = $Spawner.get_actual_citizen()
	choice._handle(actual_citizen)

