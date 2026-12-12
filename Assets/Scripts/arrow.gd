extends RigidBody2D

var mouse_pos: Vector2 = get_global_mouse_position()
var direction: Vector2

func _ready() -> void:
	can_sleep = false
	
	var speed_multiplier: float = 3
	mouse_pos = get_global_mouse_position()
	direction = global_position.direction_to(mouse_pos)
	var distance: float = global_position.distance_to(mouse_pos)
	var speed: float = distance * speed_multiplier
	
	linear_velocity = direction * speed

func _process(_delta: float) -> void:
	rotation = direction.angle()
	look_at(mouse_pos)
