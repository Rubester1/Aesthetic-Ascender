extends Node2D

var tutorial = preload("res://Floor Layouts/tutorial.tscn")
var floor1 = preload("res://Floor Layouts/floor_1.tscn")
var floor2 = preload("res://Floor Layouts/floor_2.tscn")
var floor3 = preload("res://Floor Layouts/floor_3.tscn")
var player = preload("res://Game/player.tscn")

@onready var music_player = get_node("../MusicPlayer")

func summon_floor(floor_number):
	var addedfloor = floor_number.instantiate()
	add_child(addedfloor)
	
	match floor_number:
		tutorial: music_player.change_track(music_player.Soundtracks.INTERMISSION); print("playing intermission")
		floor1: music_player.change_track(music_player.Soundtracks.FRUTIGER_AERO); print("playing frutiger")
		floor2: music_player.change_track(music_player.Soundtracks.SCENECORE); print("playing scenecore")
		floor3: music_player.change_track(music_player.Soundtracks.DECORA); print("playing decora")

func _ready() -> void:
	summon_floor(tutorial)
