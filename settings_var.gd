extends Node
signal sensitivity(value)
var file = FileAccess.open("user://options.json", FileAccess.READ)
var json = file.get_as_text()
var saved = JSON.parse_string(json)
var n = saved["sensitivity"] #values from 0.005 to 0.02

func _ready() -> void:
	sensitivity.connect(_firesignal)
	print(n,"wow")
	
	
func _firesignal(value):
	n = value
	print(n,"printed")
