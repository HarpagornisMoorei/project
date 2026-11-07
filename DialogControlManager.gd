extends Control
#VisibleInvisible
func _ready() -> void:
	self.visible = false
	$MarginContainer/VBoxContainer/Panel/BoxContainer/RichTextLabel.visibilityoff.connect(_hideShow)
	pass # Replace with function body.


func _hideShow(bools):
	if bools == true: 
		self.visible = true
	if bools == false:
		self.visible = false
