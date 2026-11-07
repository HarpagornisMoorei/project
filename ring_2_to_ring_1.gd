extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node3D) -> void:
	playerPosition.playerPosition.emit(Vector3(-9.5,0,2),Vector3(0,0,0), false)

	SceneChange.ChangeScene.emit(1, "change") #change scene

	print("switch")
	pass # Replace with function body.
