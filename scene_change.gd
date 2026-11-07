extends Node
var file
var currentScene
signal ChangeScene(id, x) #if x =3 dont write to file
func _ready():
	
	ChangeScene.connect(_change)

func _change(id, x): #load scene
	
	
	if x == "change":
		await get_tree().create_timer(1.0).timeout
		if id == 1:
			get_tree().change_scene_to_file("res://node_3d.tscn")
		if id == 2:
			get_tree().change_scene_to_file("res://ring2.tscn") #expand if needed
		if id == 3:
			get_tree().change_scene_to_file("res://menu.tscn")
	
	if id != 3 and x == "write": 
		if slotSignal.slotID == 1:  #change save directory
			file = FileAccess.open("user://Slot1/saveScene.json", FileAccess.WRITE) #save
			print("try written to slot1")
		elif slotSignal.slotID == 2:
			file = FileAccess.open("user://Slot2/saveScene.json", FileAccess.WRITE) #save
			print("try written to slot2")
		var savedData= {}
		savedData["sceneID"]=id
		var json = JSON.stringify(savedData)
		file.store_string(json)
		currentScene = id
		print("written to slot2", slotSignal.slotID)
		print("written")
		file.close()  
		


	
