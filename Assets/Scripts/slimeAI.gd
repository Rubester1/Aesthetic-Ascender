extends RigidBody2D

@onready var slime_visual: Sprite2D = $Slime
@onready var player: CharacterBody2D = get_parent().get_parent().get_parent().get_node("Player")
var health: int = 25
@onready var HPBar: ColorRect = $HP
@onready var player_dir = player.facing_direction
# -1 = left
# 1 = right
var being_damaged: bool = false

func _ready() -> void:
	#player.take_damage.connect(_damaged)
	pass

func _damaged(amount):
	#if being_damaged == true:
	print(amount)
	health-=amount
	var _tween = create_tween().tween_property(slime_visual, "modulate", Color(0.8,0,0), 0)
	var _tween2 = create_tween().tween_property(slime_visual, "modulate", Color(1,1,1), 0.25)
	
	linear_velocity = Vector2(amount*player_dir*20, -100)
	
	if health <= 0:
		var deathtween = create_tween().tween_property(self, "modulate:a", 0.0, 0.25)
		await deathtween.finished
		get_parent().get_parent().queue_free()

func _process(_delta: float) -> void:
	HPBar.size.x = health*2
	player_dir = player.facing_direction


func _on_area_2d_area_entered(_area: Area2D) -> void:
	#being_damaged = true
	pass
	


func _on_area_2d_area_exited(_area: Area2D) -> void:
	#being_damaged = false
	pass
