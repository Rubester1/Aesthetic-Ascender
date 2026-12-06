extends Control

@export var keys_list: String = "QWERTYUIOPASDFGHJKL;ZXCVBNM,./"
@export var stagger: float = 50
@export var spacing: float = 160.0
@export var key_scene: PackedScene

signal key_pressed(key: String)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_generate_keys(keys_list)

func _generate_keys(keys: String) -> void:
	"""Generates all the keys in `keys` on the keyboard."""
	for i in range(len(keys)):
		var key = keys[i]
		var new_key = key_scene.instantiate() as Button
		new_key.text = key
		new_key.position = _calc_key_pos(i)
		# Curried function:
		var callback = _get_on_button_pressed(key)
		new_key.pressed.connect(callback)
		add_child(new_key)
	
func _calc_key_pos(i: int) -> Vector2:
	"""Calculates the `i`th key's position on the keyboard."""
	var x = i % 10 * spacing
	var y = floor(i / 10)
	x += stagger * y
	y *= spacing
	return Vector2(x, y)

func _get_on_button_pressed(key: String) -> Callable:
	"""Returns a callback for when a button is pressed."""
	var on_button_pressed = func() -> void:
		key_pressed.emit(key)
	return on_button_pressed
