extends Resource

class_name Choice

@export_group("Properties")
@export var description: String
@export var consequences: Array[Consequence] = []

# return true if consequences have occured
func _handle(citizen: Node):
	for consequence in consequences:
		consequence._handle(citizen)
	
	return consequences.size() > 0
