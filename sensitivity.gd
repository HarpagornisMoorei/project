extends HSlider

var file
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var file = FileAccess.open("user://options.json", FileAccess.READ)
	var getFile = file.get_as_text()
	var savedData = JSON.parse_string(getFile)
	value = savedData["sensitivity"]
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_drag_ended(value_changed: bool) -> void:
	if value_changed == true:
		settingsVar.sensitivity.emit(value)
	saveOptions.save.emit(value, "sensitivity")
	pass # Replace with function body.
