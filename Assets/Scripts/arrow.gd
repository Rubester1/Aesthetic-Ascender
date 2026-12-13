extends RigidBody2D

var mouse_pos: Vector2 = get_global_mouse_position()
var direction: Vector2
@export var speed_multiplier: float = 1.0e3

func _ready() -> void:
	can_sleep = false
	
	mouse_pos = get_global_mouse_position()
	direction = global_position.direction_to(mouse_pos)
	
	linear_velocity = direction * speed_multiplier
	rotation = direction.angle()
