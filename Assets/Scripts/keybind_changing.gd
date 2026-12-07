class_name Keybind_changing
extends Control

var defaults : Dictionary = {65 : "Left", 87 : "Jump", 68 : "Right"} #remove if no defaults but rn have this for testing
var keybinds : Dictionary

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bindallkeys()
	#bindkey(OS.find_keycode_from_string("A"), "Left")
	# would bind the A key to the placeholder action 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func bindkey(key, action):
	if keybinds.values().has(action): #action already bound
		return 2
	if keybinds.has(key): #key alr used
		return 1
		
	var event = InputEventKey.new()
	event.keycode = key 
	keybinds[key] = action
	InputMap.add_action(keybinds[key])
	InputMap.action_add_event(keybinds[key], event)
	return 0

func rebindkey(key, action):
	var event = InputEventKey.new()
	InputMap.erase_action(keybinds[key])
	event.keycode = key 
	keybinds[key] = action
	InputMap.add_action(keybinds[key])
	InputMap.action_add_event(keybinds[key], event)

func bindallkeys():
	for i in defaults.size():
		bindkey((defaults.keys()[i]), defaults.values()[i])

func swapkeys(key1, key2):
	var event1 = keybinds[key1] 
	var event2 = keybinds[key2] 
	InputMap.erase_action(keybinds[key1])
	InputMap.erase_action(keybinds[key2])
	bindkey(key1, event2)
	bindkey(key2, event1)

func _input(event):
	if InputMap.action_get_events("placeholder") and Input.is_action_just_pressed("placeholder"):
		print("placeheld")
