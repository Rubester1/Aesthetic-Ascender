extends StaticBody2D

signal travel

var unlocked: bool = false
@onready var timer: Timer = get_node("../../HeadsUpDisplay/Hourglass/LevelTimer")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.timeout.connect(unlock)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Interact") and unlocked:
		travel.emit()

func unlock():
	unlocked = true
	$PlaceholderDoor.visible = false
	$DoorOpen.visible = true
