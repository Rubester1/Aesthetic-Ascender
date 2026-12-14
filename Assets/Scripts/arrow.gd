extends RigidBody2D

var mouse_pos: Vector2 = get_global_mouse_position()
var direction: Vector2
@export var speed_multiplier: float = 1.0e3

func _ready() -> void:
	can_sleep = false
	contact_monitor = true
	max_contacts_reported = 4
	body_entered.connect(_on_body_entered)
	get_tree().create_timer(4.0).timeout.connect(queue_free)
	
	mouse_pos = get_global_mouse_position()
	direction = global_position.direction_to(mouse_pos)
	
	linear_velocity = direction * speed_multiplier
	rotation = direction.angle()

func _on_body_entered(body: Node) -> void:
	# print(body)
	if body.is_in_group("Enemy"):
		body.damaged(10)
		queue_free()
