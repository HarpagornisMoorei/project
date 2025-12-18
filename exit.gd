extends Control



func _ready() -> void:
	self.visible=false
	var file = FileAccess.open("user://options.json", FileAccess.READ)
	var getFile = file.get_as_text()
	var savedData = JSON.parse_string(getFile)
	

#default visibility

func _input(event: InputEvent) -> void:
	
	if Input.is_action_pressed("Escape"):
		await get_tree().create_timer(0.01).timeout
		get_tree().paused = true
		
		self.visible=true
		
#Pause when esc
		

func _on_exit_button_pressed() -> void:
	
	self.visible=false
#Unpause

func _on_resume_button_pressed() -> void:
	get_tree().paused = false
	self.visible=false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
#hide and unpause when resume
