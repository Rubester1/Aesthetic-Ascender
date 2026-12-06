extends Control
var keybinds : Dictionary = {65 : "Left", 87 : "Jump", 68 : "Right"}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bindallkeys()
	#bindkey(OS.find_keycode_from_string("A"), "Left")
	# would bind the A key to the placeholder action 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func bindkey(key, action):
	var event = InputEventKey.new()
	event.keycode = key 
	keybinds[key] = action
	InputMap.add_action(keybinds[key])
	InputMap.action_add_event(keybinds[key], event)

func rebindkey(key, action):
	var event = InputEventKey.new()
	InputMap.erase_action(keybinds[key])
	event.keycode = key 
	keybinds[key] = action
	InputMap.add_action(keybinds[key])
	InputMap.action_add_event(keybinds[key], event)

func bindallkeys():
	for i in keybinds.size():
		bindkey((keybinds.keys()[i]), keybinds.values()[i])

func _input(event):
	if InputMap.action_get_events("placeholder") and Input.is_action_just_pressed("placeholder"):
		print("placeheld")
