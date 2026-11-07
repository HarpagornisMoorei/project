extends Button
var filePosition
var fileScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



func _on_pressed() -> void:
	slotSignal.slotID = 2
	slotSignal.slot.emit(2)
	var dir = DirAccess.make_dir_absolute("user://Slot2") #Create slot2
	if FileAccess.file_exists("user://Slot2/savePosition.json") == false:
		filePosition = FileAccess.open("user://Slot2/savePosition.json", FileAccess.WRITE)
	pass
	if FileAccess.file_exists("user://Slot2/saveScene.json") == false:
		fileScene = FileAccess.open("user://Slot2/saveScene.json", FileAccess.WRITE)
		var savedDatas= {}
		savedDatas["sceneID"]=1
		var jsons = JSON.stringify(savedDatas)
		fileScene.store_string(jsons)
		print("written")
		fileScene.close()
		  
	fileScene = FileAccess.open("user://Slot2/saveScene.json", FileAccess.READ)
	
		
	

	var filePosition = FileAccess.open("user://Slot2/savePosition.json", FileAccess.READ) #C:\Users\obrad\AppData\Roaming\Godot\app_userdata\training
	var json = fileScene.get_as_text()
	var jsonP = filePosition.get_as_text()
	var savedData = JSON.parse_string(json)
	var savedDataP = JSON.parse_string(jsonP)
	var SceneID = savedData["sceneID"]
	playerPosition.globalPosition.y = savedDataP["positionY"] #initialize position
	playerPosition.globalPosition.x = savedDataP["positionX"]
	playerPosition.globalPosition.z = savedDataP["positionZ"]
	playerPosition.globalRotation.y = savedDataP["rotationY"] #initialize rotaiton
	playerPosition.globalRotation.x = savedDataP["rotationX"]
	playerPosition.globalRotation.z = savedDataP["rotationZ"]
	SceneChange.ChangeScene.emit(SceneID, "change") #change scene
	fileScene.close()
	filePosition.close()
	print(SceneID)
	pass
	
