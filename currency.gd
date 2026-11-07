extends RichTextLabel
var sum = 0


func _ready() -> void:
	self.text=str(sum)
	currencySignal.money.connect(_gain)
	pass # Replace with function body.

func _gain(currency):
	sum = currency + sum #sum up int
	self.text=str(sum) #convert to string
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
