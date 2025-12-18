extends Area3D

func _on_body_entered(body: Node3D) -> void:
	CutsceneSignal.cutscene.emit(Vector3(0,2,3), Vector3(0,0,0))
	
	print("area entered11")

	pass # Replace with function body.


func _on_body_exited(body: Node3D) -> void:
	CutsceneSignal.camera.emit(false)
	print("exited")
	pass # Replace with function body.
