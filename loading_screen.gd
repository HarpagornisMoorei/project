extends Control
var progress: Array = []
var progressss
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.visible = false
	print("does it work")
	SceneChange.ChangeScene.connect(_show_loading_screen)
	pass # Replace with function body.


func _show_loading_screen(id,x):
	if x == "change": #something keeps sending "write" signal on _ready, idk waht
		self.visible = true
		
	print("workfinished")
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _process(delta: float) -> void:
	
	
	
	
	pass
