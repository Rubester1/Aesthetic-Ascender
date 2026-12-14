extends RigidBody2D

@export var jump_power: float = 600.0

@onready var aggro_face: Sprite2D = $"Faces/SlimeAggroFace"
@onready var attacked_face: Sprite2D = $"Faces/SlimeAttackedFace"
@onready var dizzy_face: Sprite2D = $"Faces/SlimeDizzyFace"
@onready var slime_visuals: Node2D = $Sprites
@onready var player = get_tree().root.get_node("/root/Menus/Game/Player") #get_node("../../../Player") #get_parent().get_parent().get_parent().get_node("Player")
var health: int = 25
@onready var HPBar: ColorRect = $HP
@onready var player_dir = player.facing_direction
# -1 = left
# 1 = right

var frozen: bool = false

func _ready() -> void:
	aggro_face.visible = true
	attacked_face.visible = false
	top_level = true
	$JumpTimer.wait_time = randf_range(1.0, 1.5)
	
	$AttackHitbox.monitorable = false
	$AttackHitbox.monitoring = false

func faces(face: String):
	
	if face == "dizzy":
		aggro_face.visible = false
		dizzy_face.visible = true
	
	if face == "aggro":
		aggro_face.visible = false
		attacked_face.visible = true
		
		await get_tree().create_timer(0.25).timeout
		
		aggro_face.visible = true
		attacked_face.visible = false
		dizzy_face.visible = false

func damaged(amount):
	if amount != -1:
		if not frozen:
			faces("aggro")
		
		#if being_damaged == true:
		# print(amount)
		health-=amount
		var _tween = create_tween().tween_property(slime_visuals, "modulate", Color(0.8,0,0), 0)
		var _tween2 = create_tween().tween_property(slime_visuals, "modulate", Color(1,1,1), 0.25)
		
		linear_velocity = Vector2(amount*player_dir*20, -100)
		
		if health <= 0:
			var deathtween = create_tween().tween_property(self, "modulate:a", 0.0, 0.25)
			await deathtween.finished
			queue_free()
	
	elif amount == -1:
		faces("dizzy")
		
		var _tween = create_tween().tween_property(slime_visuals, "modulate", Color(0.25,0.25,0.25), 0)
		var _tween2 = create_tween().tween_property(slime_visuals, "modulate", Color(1,1,1), 0.25)
		
		linear_velocity = Vector2(player_dir*10, -100) 
		
		frozen = true
		
		await get_tree().create_timer(randf_range(3.5, 4.5)).timeout
		
		frozen = false
		aggro_face.visible = true
		attacked_face.visible = false
		dizzy_face.visible = false

func _process(_delta: float) -> void:
	HPBar.size.x = health*2
	player_dir = player.facing_direction

func hitboxes():
	#print("Hitboxes")
	
	$AttackHitbox.monitorable = true
	$AttackHitbox.monitoring = true
	
	await get_tree().create_timer(0.4).timeout
	#print("timeout")
	
	$AttackHitbox.monitorable = false
	$AttackHitbox.monitoring = false

func _on_jump_timer_timeout() -> void:
	if not frozen:
		hitboxes()
		var dir = (player.global_position - global_position).normalized()
		var force = jump_power * dir
		apply_impulse(force)
	
	$JumpTimer.wait_time = randf_range(1.0, 1.5)


func _on_attack_hitbox_body_entered(body: Node2D) -> void:
	#print(body.name)
	if body.name.begins_with("Player"):
		body.damaged(5)
