extends Control

@onready var main: Control = $"Main Menu"
@onready var creds: Control = $"Credits"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	main.visible = true
	creds.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass




func _on_play_button_pressed() -> void:
	main.visible = false


func _on_credits_button_pressed() -> void:
	main.visible = false
	creds.visible = true


func _on_x_buttom_pressed() -> void:
	main.visible = true
	creds.visible = false
