extends Node
#change position after switching scenes
signal playerPosition(vector,rotation, x)

var file
var savedPosition = Vector3(0,0,0)
var savedRotation=Vector3(0,0,0)
var globalPosition=Vector3(0,0,0)
var globalRotation=Vector3(0,0,0)
func _ready() -> void:
	
	playerPosition.connect(switchPosition)
	
func switchPosition(vector,rotation, x): #custom position
	if x == true:
		globalPosition =vector
		globalRotation=rotation
		print(vector, "vector")
		if slotSignal.slotID == 1: #change save directory
			file = FileAccess.open("user://Slot1/savePosition.json", FileAccess.WRITE)
		elif  slotSignal.slotID == 2:
			file = FileAccess.open("user://Slot2/savePosition.json", FileAccess.WRITE)
		var savedData= {} #write
		savedData["positionY"]=globalPosition.y
		savedData["positionX"]=globalPosition.x
		savedData["positionZ"]=globalPosition.z
		savedData["rotationY"]=globalRotation.y
		savedData["rotationX"]=globalRotation.x
		savedData["rotationZ"]=globalRotation.z
		var json = JSON.stringify(savedData)
		file.store_string(json)
		file.close()
	else:
		globalPosition =vector
		globalRotation=rotation
	pass # Replace with function body.
