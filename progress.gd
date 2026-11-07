extends Node
signal saveProgress(object, Progress)

var file
var getFile
var savedData
var saved

var progressVar
# Called when the node enters the scene tree for the first time.
func _ready():
	slotSignal.slot.connect(_slot)
	
func _slot(id) -> void: #initialize dictionary
	
	if id == 1:
		file = FileAccess.open("user://Slot1/Progress.json", FileAccess.READ)
	if id == 2:
		file = FileAccess.open("user://Slot2/Progress.json", FileAccess.READ)
	getFile = file.get_as_text()
	savedData = JSON.parse_string(getFile)
	saved = savedData
	saveProgress.connect(_progress_update)
	pass # Replace with function body.

func _progress_update(object, Progress): #write to dictonary
	print(object, Progress, "data")
	if slotSignal.slotID == 1: #change save directory
		file = FileAccess.open("user://Slot1/Progress.json", FileAccess.WRITE_READ)
	elif  slotSignal.slotID == 2:
		file = FileAccess.open("user://Slot2/Progress.json", FileAccess.WRITE_READ)
	print (savedData, "file")
	saved[object] =Progress
	var json = JSON.stringify(saved)
	file.store_string(json)
	file.close()
