extends Node
signal save(Options)
var file = FileAccess.open("user://options.json", FileAccess.READ)
var getFile = file.get_as_text()
var savedData = JSON.parse_string(getFile)
var saved = savedData

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	save.connect(_save)
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _save(Options, object):
	file = FileAccess.open("user://options.json", FileAccess.WRITE_READ)
	print (savedData, "file")
	saved[object] =Options
	var json = JSON.stringify(saved)
	file.store_string(json)
	file.close()
	pass
