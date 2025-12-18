extends Button


func _ready() -> void:
	print(get_signal_connection_list("pressed"), "Info")
