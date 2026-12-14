extends Node2D

var tutorial = preload("res://Floor Layouts/tutorial.tscn")
var floor1 = preload("res://Floor Layouts/floor_1.tscn")
var floor2 = preload("res://Floor Layouts/floor_2.tscn")
var floor3 = preload("res://Floor Layouts/floor_3.tscn")
var player = preload("res://Game/player.tscn")

var current_floor: int = 0
var addedfloor = null

@onready var music_player: AudioStreamPlayer = get_node("../MusicPlayer")
@onready var timer = get_node("HeadsUpDisplay/Hourglass/LevelTimer")

# Enemies
var slime: PackedScene = preload("res://Assets/Objects/slime.tscn")

func summon_enemy(type, x, y):
	var this_enemy = type.instantiate()
	addedfloor.add_child(this_enemy)
	this_enemy.global_position = Vector2(x, y)

func summon_floor(floor_name, reset_music = true):
	if addedfloor:
		addedfloor.queue_free()
	
	$Player.frozen = true
	$Player.velocity = Vector2(0,0)
	$Player.position = Vector2(0,-30)
	
	addedfloor = floor_name.instantiate()
	add_child(addedfloor)
	
	addedfloor.get_node("Door").travel.connect(next_floor)
	
	$Player.frozen = false
	
	match floor_name:
		tutorial: timer.wait_time = 20; timer.start(); if reset_music: music_player.change_track(music_player.Soundtracks.INTERMISSION); if reset_music: print("playing intermission"); current_floor = 0;
		floor1:
			timer.wait_time = 90
			timer.start()
			if reset_music: music_player.change_track(music_player.Soundtracks.FRUTIGER_AERO);
			if reset_music: print("playing frutiger");
			current_floor = 1
			
			
			summon_enemy(slime, -260, -180)
			
			await get_tree().create_timer(90.0/11.0).timeout
			
			summon_enemy(slime, 260, -180)
			
			await get_tree().create_timer(90.0/11.0).timeout
			
			summon_enemy(slime, 260, -80)
			
			await get_tree().create_timer(90.0/11.0).timeout
			
			summon_enemy(slime, -260, -80)
			
			await get_tree().create_timer(90.0/11.0).timeout
			
			summon_enemy(slime, -260, -180)
			
			await get_tree().create_timer(90.0/11.0).timeout
			
			summon_enemy(slime, 260, -80)
			
			await get_tree().create_timer(90.0/11.0).timeout
			
			summon_enemy(slime, 260, -180)
			summon_enemy(slime, -260, -80)
			
			await get_tree().create_timer(90.0/11.0).timeout
			
			summon_enemy(slime, 260, -80)
			summon_enemy(slime, -260, -180)
			
			await get_tree().create_timer(90.0/11.0).timeout
			
			summon_enemy(slime, 260, -180)
			summon_enemy(slime, -260, -180)
			summon_enemy(slime, 260, -80)
			summon_enemy(slime, -260, -80)
			summon_enemy(slime, 260, -45)
			summon_enemy(slime, -260, 45)
			summon_enemy(slime, 0, -180)
			summon_enemy(slime, -400, -45)
			summon_enemy(slime, 400, -45)
			summon_enemy(slime, -475, -180)
			summon_enemy(slime, 475, -180)
			
		floor2: timer.wait_time = 90; timer.start(); if reset_music: music_player.change_track(music_player.Soundtracks.SCENECORE); if reset_music: print("playing scenecore"); current_floor = 2;
		floor3: timer.wait_time = 90; timer.start(); if reset_music: music_player.change_track(music_player.Soundtracks.DECORA); if reset_music: print("playing decora"); current_floor = 3;
	
	await timer.timeout
	
	#var tween = create_tween()
	#tween.tween_property(music_player, "volume_db", -80.0, 1.0)
	#await tween.finished
	#music_player.stop()
	#music_player.volume_db = 0.0
	

func next_floor():
	match current_floor:
		0: summon_floor(floor1)
		1: summon_floor(floor2)
		2: summon_floor(floor3)
		3: print("not yet")

func on_death():
	match current_floor:
		0: summon_floor(tutorial, false)
		1: summon_floor(floor1, false)
		2: summon_floor(floor2, false)
		3: summon_floor(floor3, false)

func _ready() -> void:
	$Player.player_died.connect(on_death)
	summon_floor(tutorial)
