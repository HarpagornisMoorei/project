extends MeshInstance3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	inventory.equip.connect(_load)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _load(theMesh, script):
	self.mesh = load(theMesh) #load 3d model
	self.set_script(load(script)) #load script
	print("item recieved" , theMesh , script )
	pass
