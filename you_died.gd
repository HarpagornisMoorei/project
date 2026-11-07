extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.visible = false
	healthSignal.dead.connect(_you_died)
	pass # Replace with function body.

func _you_died(dead):
	if dead==true:
		print("DEAD")
		get_tree().paused = true
		self.visible = true
		await get_tree().create_timer(1).timeout
		get_tree().paused = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
