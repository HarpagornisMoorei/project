extends Button

func _pressed():
	SceneChange.ChangeScene.emit(3, "change")
	print("clicked")
