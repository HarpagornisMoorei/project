extends Button

func _pressed(): 
	slotSignal.slotID=1
	slotSignal.slot.emit(1)
	var dir = DirAccess.make_dir_absolute("user://Slot1")
	var test 
	
	var file = FileAccess.open("user://Slot1/saveScene.json", FileAccess.READ)
	
	
	

	var filePosition = FileAccess.open("user://Slot1/savePosition.json", FileAccess.READ) #C:\Users\obrad\AppData\Roaming\Godot\app_userdata\training
	var json = file.get_as_text()
	var jsonP = filePosition.get_as_text()
	var savedData = JSON.parse_string(json)
	var savedDataP = JSON.parse_string(jsonP)
	var SceneID = savedData["sceneID"]
	playerPosition.globalPosition.y = savedDataP["positionY"] #initialize position
	playerPosition.globalPosition.x = savedDataP["positionX"]
	playerPosition.globalPosition.z = savedDataP["positionZ"]
	playerPosition.globalRotation.y = savedDataP["rotationY"] #initialize rotation
	playerPosition.globalRotation.x = savedDataP["rotationX"]
	playerPosition.globalRotation.z = savedDataP["rotationZ"]
	SceneChange.ChangeScene.emit(SceneID, "change") #change scene
	file.close()
	filePosition.close()
	print(SceneID)
	pass
