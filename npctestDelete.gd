extends MeshInstance3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	for n in 2:
		var mob = get_node("../NPC").duplicate()
		var mob_spawn_location = get_node("../spawnPath/spawnLocation")
		var vec = NavigationServer3D.region_get_random_point(get_node("../NavigationRegion3D").get_rid(),1,false)
		mob_spawn_location.progress_ratio = randf()
		mob.position = vec
		add_child(mob)
		print(vec, "check")
		await get_tree().create_timer(5).timeout
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
