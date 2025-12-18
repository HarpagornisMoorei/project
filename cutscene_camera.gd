extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CutsceneSignal.cutscene.connect(_changelocation)
	CutsceneSignal.camera.connect(_changestate)
	
	
	pass # Replace with function body.


func _changelocation(xyz, rot):
	position = xyz
	rotation = rot
	
	$Camera3D.current= true
	print("recieved")
	pass
func _changestate(state):
	$Camera3D.current= state
