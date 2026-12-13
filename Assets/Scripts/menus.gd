extends Control

@onready var main: Control = $"Main Menu"
@onready var creds: Control = $"Credits"

var game: PackedScene = preload("res://Game/game.tscn")


func _ready() -> void:
	main.visible = true
	creds.visible = false
	top_level = true

func _on_play_button_pressed() -> void:
	main.visible = false
	var newgame = game.instantiate()
	add_child(newgame)

func _on_credits_button_pressed() -> void:
	main.visible = false
	creds.visible = true

func _on_x_buttom_pressed() -> void:
	main.visible = true
	creds.visible = false
