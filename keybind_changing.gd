extends Control
var keybinds : Dictionary

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
<<<<<<< Updated upstream
	keybinds["A"] = "explode" 
	pass # Replace with function body.
=======
	keybinds[65] = "placeholder" 
	rebindkey(OS.find_keycode_from_string("A"))
	# would bind the A key to the placeholder action 
	
>>>>>>> Stashed changes


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func rebindkey(key):
	var event = InputEventKey.new()
	event.keycode = key 
<<<<<<< Updated upstream
	InputMap.action_add_event(keybinds[event], event)
=======
	InputMap.add_action(keybinds[key])
	InputMap.action_add_event(keybinds[key], event)

func _input(event):
	if InputMap.action_get_events("placeholder") and Input.is_action_just_pressed("placeholder"):
		print("placeheld")
>>>>>>> Stashed changes
