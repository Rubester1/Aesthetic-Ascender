class_name KeybindChanging
extends Control

var defaults : Dictionary = {65 : "Left", 87 : "Jump", 68 : "Right", KEY_SPACE : "Groundslam", KEY_1 : "Equip Sword", KEY_2 : "Equip Bow", KEY_P : "Summon Clipper", KEY_E : "Twirl"} #remove if no defaults but rn have this for testing
var keybinds : Dictionary

enum BindStatus {
	SUCCESS,
	KEY_USED,
	ACTION_USED
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bindall_defaults()
	#bindkey(OS.find_keycode_from_string("A"), "Left")
	# would bind the A key to the placeholder action 

func bindkey(key, action) -> BindStatus:
	if keybinds.values().has(action): #action already bound
		return BindStatus.ACTION_USED
	if keybinds.has(key): #key alr used
		return BindStatus.KEY_USED
		
	var event = InputEventKey.new()
	event.keycode = key 
	keybinds[key] = action
	InputMap.add_action(keybinds[key])
	InputMap.action_add_event(keybinds[key], event)
	return BindStatus.SUCCESS

func rebindkey(key, action):
	var event = InputEventKey.new()
	InputMap.erase_action(keybinds[key])
	event.keycode = key 
	keybinds[key] = action
	InputMap.add_action(keybinds[key])
	InputMap.action_add_event(keybinds[key], event)

func bindall_defaults():
	for i in defaults.size():
		bindkey((defaults.keys()[i]), defaults.values()[i])

func swapkeys(key1, key2):
	var event1 = keybinds[key1] 
	var event2 = keybinds[key2] 
	InputMap.erase_action(keybinds[key1])
	InputMap.erase_action(keybinds[key2])
	bindkey(key1, event2)
	bindkey(key2, event1)

#func _input(event):
	#if InputMap.action_get_events("placeholder") and Input.is_action_just_pressed("placeholder"):
		#print("placeheld")
