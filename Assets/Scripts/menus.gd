extends Control

@onready var main: Control = $"Main Menu"
@onready var creds: Control = $"Credits"

@onready var buttonplay: Button = $"Main Menu/PlayButton"
@onready var buttoncreds: Button = $"Main Menu/CreditsButton"

var game: PackedScene = preload("res://Game/game.tscn")


func _ready() -> void:
	main.visible = true
	creds.visible = false
	top_level = true

func _on_play_button_pressed() -> void:
	main.visible = false
	buttonplay.visible = true
	buttoncreds.visible = true
	var newgame = game.instantiate()
	add_child(newgame)

func _on_credits_button_pressed() -> void:
	creds.visible = true
	buttonplay.visible = false
	buttoncreds.visible = false

func _on_x_buttom_pressed() -> void:
	creds.visible = false
	buttonplay.visible = true
	buttoncreds.visible = true
