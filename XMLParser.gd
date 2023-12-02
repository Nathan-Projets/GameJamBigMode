extends Node

var data_file = "res://Data/requests_data.xml"
var data_xml = null
var data_dict = null

func _ready():
	data_xml = parse_xml(data_file)

func init():
	if data_xml == null:
		print("No data to initialize, please parse xml before anything.")
		return
	
	var header = data_xml[0].map(func(obj): return obj.data)
	var objects = []
	
	for idx in range(2, len(data_xml) - 1):
		var object = {}
		var data_array = data_xml[idx]
		
		for i in range(data_array.size()):
			var data = data_array[i].data
			if data_array[i].type == "Number":
				data = int(data)
			elif data_array[i].type == "String":
				if "negative" in header[i] or "positive" in header[i]:
					if "NOTHING" not in data:
						data = data.split(", ", true)
					else:
						data = []
			object[header[i]] = data
		objects.append(object)
	
	data_dict = objects
	Messenger.DATA_LOADED.emit()

func parse_xml(filepath: String) -> Array:
	var parser = XMLParser.new()
	parser.open(filepath)
	
	var parse_data = []
	var row = []
	var cell_type = ""
	
	while parser.read() != ERR_FILE_EOF:
		var type = parser.get_node_type()
		
		if type == XMLParser.NODE_ELEMENT:
			if parser.get_node_name() == "Row": # not on one line if only so godot stop annoying me with errors
				row = []
			if parser.get_node_name() == "Data":
				cell_type = parser.get_attribute_value(0) # expect the type to be the first attribute, not have the time to check for every attribute, etc

		if type == XMLParser.NODE_ELEMENT_END:
			if parser.get_node_name() == "Row": # not on one line if only so godot stop annoying me with errors
				parse_data.append(row)
				row = []
			if parser.get_node_name() == "Data":
				cell_type = ""
		
		if type == XMLParser.NODE_TEXT:
			var data = parser.get_node_data()
			if data.strip_edges(true, true): # to remove \t, \n, etc from string
				if cell_type != "":
					var data_formated = {
						"type": cell_type,
						"data": data
					}
					row.append(data_formated)
	
	return parse_data
