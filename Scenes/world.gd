extends Node3D


@onready var hud_quests = $HUD_Quests


func _on_citizen_citizen_arrived_parlor():
	$Player.lock()
	hud_quests.show()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _on_hud_quests_choice_decided(choice: String):
	$Player.unlock()
	hud_quests.hide()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	if (choice == "Kill him"):
		$PathToParlor/PathFollow3D/Citizen.kill()
	elif (choice == "Begone"):
		$PathToParlor/PathFollow3D/Citizen.kick_out()
	
