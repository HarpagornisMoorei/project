extends Node
#change position after switching scenes
signal playerPosition(vector, x)

var file
var globalPosition=Vector3(0,0,0)
func _ready() -> void:
	
	playerPosition.connect(switchPosition)
	
func switchPosition(vector,x): #custom position
	if x == true:
		globalPosition =vector
		print(vector, "vector")
		if slotSignal.slotID == 1: #change save directory
			file = FileAccess.open("user://Slot1/savePosition.json", FileAccess.WRITE)
		elif  slotSignal.slotID == 2:
			file = FileAccess.open("user://Slot2/savePosition.json", FileAccess.WRITE)
		var savedData= {}
		savedData["positionY"]=globalPosition.y
		savedData["positionX"]=globalPosition.x
		savedData["positionZ"]=globalPosition.z
		var json = JSON.stringify(savedData)
		file.store_string(json)
		file.close()
	else:
		globalPosition =vector
	
	pass # Replace with function body.
