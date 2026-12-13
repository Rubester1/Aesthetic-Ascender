extends Control

signal new_dial_level(level: int)

func set_dial_level(level: int) -> void:
	$Dial.set_dial_level(level)

func _process(_delta: float) -> void:
	var timer = $Hourglass/LevelTimer
	var frac = 1-timer.time_left/timer.wait_time
	set_dial_level(int(11*frac)+1)


func _on_dial_new_level(level: int) -> void:
	new_dial_level.emit(level)
