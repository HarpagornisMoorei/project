extends RichTextLabel
signal visibilityoff(bools)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dialogBox.dialogue.connect(_writeDialogue)
	
	pass # Replace with function body.


func _writeDialogue(texts):
	
	for n in texts.size(): #scrolls through array
		print(texts[n])
		visibilityoff.emit(true) # visible
		self.text = texts[n]
		await dialogBox.nextDialog #awaits signal to continue
		
	self.text= ""
	visibilityoff.emit(false) # invisible
	pass
