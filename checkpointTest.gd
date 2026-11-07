extends Area3D



func _on_body_entered(body: Node3D) -> void:
	playerPosition.playerPosition.emit(position,Vector3(0,70,0), true)
	playerPosition.savedPosition = position
	playerPosition.savedRotation = Vector3(0,70,0)
	SceneChange.ChangeScene.emit(2, "write")
	print("saved")

	pass # Replace with function body.
