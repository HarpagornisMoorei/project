extends ColorRect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	healthSignal.health.connect(_takeHealth)
	pass # Replace with function body.

func _takeHealth(health):
	size.x = size.x-health
	if size.x == 0:
		healthSignal.dead.emit(true)
		print("you died")
		await get_tree().create_timer(1).timeout
		size.x = 200
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
