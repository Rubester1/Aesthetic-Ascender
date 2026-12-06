extends Control
var keybinds : Dictionary

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	keybinds["A"] = "explode" 
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func rebindkey(key):
	var event = InputEventKey.new()
	event.keycode = key 
	InputMap.action_add_event(keybinds[event], event)
