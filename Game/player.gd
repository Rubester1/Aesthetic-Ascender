extends CharacterBody2D

class_name Player

signal player_died

var health: float = 50
@onready var HPBar: ColorRect = $HP
var invincible: bool = false
var frozen: bool = true

var current_health: float = 50
var previous_current_health: float = 50

#signal take_damage(amount: float)
signal touchingfloor
@export var walljump_force: int = 100

@export var SPEED = 450.0
@export var JUMP_VELOCITY = -500.0
var GRAVITY = Vector2(0, 980)

var COYOTE_DURATION: float = 0.12
var COYOTE_TIME: float = 0.0
var TWIRL_CD: float = 2.0 # CD = Cooldown
var STAMINA: int = 100
var moving_direction: String = ""
# var calculate_velocity_x: bool = true
var disable_left: bool = false
var disable_right: bool = false

@onready var wjtimer: Timer = $WJTimer # WJ stands for Wall Jump for those who just joined the stream btw

# ALL WEAPONS
var mouse_pos = get_global_mouse_position()
var current_weapon: String = "Sword"
var sword_cd: bool = false
var bow_cd: bool = false
var damage_amount: float = 5.0

var sword_unlocked: bool = true
var bow_unlocked: bool = true

# SWORD
@onready var SwordHandle: Node2D = $"Flippables/SwordHandle"
@onready var SwordHitbox: Area2D = SwordHandle.get_node("Sword/Area2D")

func disable_sword_collider():
	SwordHitbox.monitorable = false
	SwordHitbox.monitoring = false

func enable_sword_collider():
	SwordHitbox.monitorable = true
	SwordHitbox.monitoring = true

# BOW
@onready var Bow: Node2D = $"Flippables/Bow"
@onready var BowString: AnimatedSprite2D = Bow.get_node("Group/BowString")
@onready var BowHitbox: Area2D = Bow.get_node("Group/Bow/Area2D")
@onready var BowGroup: Node2D = Bow.get_node("Group")

func bow_collider(enable: bool):
	if enable:
		BowHitbox.monitorable = true
		BowHitbox.monitoring = true
	elif not enable:
		BowHitbox.monitorable = false
		BowHitbox.monitoring = false

var arrow: PackedScene = preload("res://Assets/Objects/arrow.tscn")

#var bow_maintween: Tween = create_tween()
#var bow_specialtween: Tween = create_tween()

# BOMB
#var bomb_maintween: Tween = create_tween()
#var bomb_specialtween: Tween = create_tween()

# GROUNDSLAM
@onready var GroundslamHitbox: Area2D = get_node("Groundslam Collision")

func disable_gs_collider():
	GroundslamHitbox.monitorable = false
	GroundslamHitbox.monitoring = false
	
	await get_tree().create_timer(0.1).timeout
	
	invincible = false

func enable_gs_collider():
	GroundslamHitbox.monitorable = true
	GroundslamHitbox.monitoring = true



func _ready() -> void: #test for cursor cycling
	CursorNode.ctimer.start()
	disable_sword_collider()
	disable_gs_collider()
	bow_collider(false)
	top_level = true


func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	if is_on_floor():
		COYOTE_TIME = 0.12
		touchingfloor.emit()
	
	elif not is_on_floor():
		# GROUNDSLAM CODE (working)
		if Input.is_action_just_pressed("Groundslam") and COYOTE_TIME < 0.12 and not invincible:
			damage_amount = 15.0
			invincible = true
			print(invincible)
			enable_gs_collider()
			velocity.y = 2000
			await touchingfloor
			disable_gs_collider()
			
			

		# WALLJUMP CODE
		if is_on_wall_only() and velocity.y > 0 and (Input.is_action_pressed("Left") or Input.is_action_pressed("Right")):
			velocity.y = 100
			
			# Check which wall the player is facing
			if Input.is_action_pressed("Left"):
				moving_direction = "Left"
			elif Input.is_action_pressed("Right"):
				moving_direction = "Right"
			
			# When the player jumps, send them in the opposite direction horizontally
			# Also give them a jump
			if Input.is_action_just_pressed("Jump"):
				wjtimer.start()
				#velocity.y = JUMP_VELOCITY + 100
				match moving_direction:
					"Left": 
						velocity += Vector2(walljump_force, JUMP_VELOCITY)
						#disable_left = true
						#disable_right = false
					"Right": 
						velocity += Vector2(-walljump_force, JUMP_VELOCITY)
						#disable_right = true
						#disable_left = false
				
			#if not wjtimer.is_stopped():
				
				
		else:
			velocity += GRAVITY * delta
		
		COYOTE_TIME -= delta
		
		## TWIRL CODE (missing its cooldown timer)
		#if Input.is_action_just_pressed("Twirl") and TWIRL_CD == 0.0:
			## Temporarily reduce velocity, like in the Mario games!
			#velocity.y -= 0.9 * velocity.y
	
	# Handle jump.
	if Input.is_action_just_pressed("Jump") and COYOTE_TIME > 0 and not frozen:
		velocity.y = JUMP_VELOCITY
		COYOTE_TIME = 0.0
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	#print(direction)
	#if direction == -1 and disable_left == true:
		#move_and_slide()
		#return
	#if direction == 1 and disable_right == true:
		#move_and_slide()
		#return
	
	if direction and not frozen:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	move_and_slide()

var facing_direction: int = 1

func damaged(amount):
	#if being_damaged == true:
	# print(amount)
	if invincible == false:
		health-=amount
		var _tween = create_tween().tween_property($Flippables, "modulate", Color(0.8,0,0), 0)
		var _tween2 = create_tween().tween_property($Flippables, "modulate", Color(1,1,1), 0.25)
	
	#velocity = Vector2(amount*direction*20, -100)
	
	if health <= 0:
		player_died.emit()
		health = 50
		#print("died")

func _process(_delta: float) -> void:
	## Constantly increase this so the Twirl Cooldown goes immediately after a twirl is used
	#if TWIRL_CD != 2.0:
		#TWIRL_CD += 0.1
	
	# Handles updating health bar
	HPBar.size.x = health*2
	
	# Handles weapon swapping
	if Input.is_action_just_pressed("Equip Sword"):
		SwordHandle.visible = true
		Bow.visible = false
		current_weapon = "Sword"
	elif Input.is_action_just_pressed("Equip Bow"):
		SwordHandle.visible = false
		Bow.visible = true
		current_weapon = "Bow"
	
	# If the mouse is to the left of the player, look left by mirroring everything visual, and vice versa
	mouse_pos = get_global_mouse_position()
	if mouse_pos.x > position.x: $Flippables.scale.x = 1; facing_direction = 1
	elif mouse_pos.x < position.x: $Flippables.scale.x = -1; facing_direction = -1
	
	# Sword Logicccccc
	if current_weapon == "Sword":
		
		# Remember to do 3 things: Start the CD, enable the collider, and set the damage amount
		if Input.is_action_just_pressed("MainAttack") and not sword_cd:
			sword_cd = true
			damage_amount = 5.0
			enable_sword_collider()
			
			#swing sword
			var sword_maintween = create_tween().tween_property(SwordHandle, "rotation", PI/2, 0.15).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			await sword_maintween.finished
			
			#reset
			var sword_resettween = create_tween().tween_property(SwordHandle, "rotation", 0, 0.15).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			await sword_resettween.finished
			
			disable_sword_collider()
			sword_cd = false
		elif Input.is_action_just_pressed("SpecialAttack") and not sword_cd:
			sword_cd = true
			damage_amount = 20.0
			
			#draw back sword
			var _sword_specialtween = create_tween().tween_property(SwordHandle, "rotation", deg_to_rad(78), 0.15).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			var sword_specialtween2 = create_tween().tween_property(SwordHandle, "position", Vector2(-16,12), 0.30).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			await sword_specialtween2.finished
			
			#stab
			enable_sword_collider()
			var sword_specialtween3 = create_tween().tween_property(SwordHandle, "position", Vector2(13,12), 0.075).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			await sword_specialtween3.finished
			disable_sword_collider()
			var sword_specialtween4 = create_tween().tween_property(SwordHandle, "position", Vector2(0,12), 0.25).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			await sword_specialtween4.finished
			
			#reset
			var sword_resettween = create_tween().tween_property(SwordHandle, "rotation", 0, 0.35).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			var _sword_resettween2 = create_tween().tween_property(SwordHandle, "position", Vector2(15,13), 0.15).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			await sword_resettween.finished
			
			sword_cd = false
	
	# Bow Logicccccc
	elif current_weapon == "Bow":
		Bow.look_at(mouse_pos)
		
		if Input.is_action_just_pressed("MainAttack") and not bow_cd:
			bow_cd = true
			
			BowString.play()
			await BowString.animation_finished
			
			var new_arrow = arrow.instantiate()
			new_arrow.position = position
			get_parent().add_child(new_arrow)
			
			bow_cd = false
		elif Input.is_action_just_pressed("SpecialAttack") and not bow_cd:
			bow_cd = true
			
			# -1 is the stun damage amount
			damage_amount = -1
			
			var whacktweenposition = create_tween().tween_property(BowGroup, "position", Vector2(8, -1), 0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			var _whacktweenrotate = create_tween().tween_property(BowGroup, "rotation", deg_to_rad(-15), 0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			await whacktweenposition.finished
			
			bow_collider(true)
			
			var whacktweenrotate2 = create_tween().tween_property(BowGroup, "rotation", deg_to_rad(110), 0.1).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			await whacktweenrotate2.finished
			
			bow_collider(false)
			
			var whacktweenrotate3 = create_tween().tween_property(BowGroup, "rotation", deg_to_rad(55), 0.1).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			await whacktweenrotate3.finished
			
			var whacktweenpositionreset = create_tween().tween_property(BowGroup, "position", Vector2(0,0), 0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			var _whacktweenrotatereset = create_tween().tween_property(BowGroup, "rotation", 0, 0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
			await whacktweenpositionreset.finished
			
			bow_cd = false
	
	#elif current_weapon == "Sword":
	#	if Input.is_action_just_pressed("MainAttack") and not sword_cd:
	#		pass
	#	elif Input.is_action_just_pressed("SpecialAttack") and not sword_cd:
	#		pass
	
	#elif current_weapon == "Sword":
	#	if Input.is_action_just_pressed("MainAttack") and not sword_cd:
	#		pass
	#	elif Input.is_action_just_pressed("SpecialAttack") and not sword_cd:
	#		pass
	
	
	




func _on_wj_timer_timeout() -> void:
	#disable_left = false
	#disable_right = false
	wjtimer.stop()


func _on_area_2d_area_entered(_area: Area2D) -> void:
	#take_damage.emit(damage_amount)
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	# print(body)
	if body.is_in_group("Enemy"):
		body.damaged(damage_amount)


func _on_groundslam_collision_body_entered(body: Node2D) -> void:
	if body.is_in_group("Enemy"):
		body.damaged(damage_amount)
		velocity.y = -450
