extends Resource

class_name Choice

enum CHOICE {
	YES,
	NO,
	OTHER
}

@export_group("Properties")
@export var description: String
@export var consequences: Array[Consequence] = []
@export var type: CHOICE

# return true if consequences have occured
func _handle(citizen: Node):
	for consequence in consequences:
		consequence._handle(citizen)
	
	return consequences.size() > 0
