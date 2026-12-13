extends Node2D

@onready var player = get_parent()
@onready var hitbox = $Area2D 
@onready var animation = $TextureRect/AnimationPlayer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	animation.play("RESET")
	hitbox.monitoring = false
	hitbox.monitorable = false
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_summonclipper() -> void:
	print("summon")
	player.clippersummoned = true
	show() # Replace with function body.
	


func _on_player_attackclipper() -> void:
	hitbox.monitoring = true
	hitbox.monitorable = true
	player.damage_amount = 12
	animation.play("rush")
	await animation.animation_finished
	hitbox.monitoring = false
	hitbox.monitorable = false
	hide()
	player.clippersummoned = false
