extends Control

@export var stats: Resource


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.visible = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _input(event: InputEvent) -> void:
	
	if Input.is_action_pressed("inventory"):
		self.visible= true
	if Input.is_action_just_released("inventory"):
		self.visible= false
		
		
		
	pass
