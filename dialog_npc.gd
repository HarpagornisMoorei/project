extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node3D) -> void:
	if progress.saved["npcTalked"] == false:
		dialogBox.dialogue.emit(["Hollo kind sir", "How are u", "We will never see each other again"])
		progress.saveProgress.emit("npcTalked", true)
	pass # Replace with function body.
