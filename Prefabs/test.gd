extends Node3D

@onready var mage = $Mage

func _ready():
	await get_tree().create_timer(3).timeout
	mage.move_to($Marker3D)
