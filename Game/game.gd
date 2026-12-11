extends Node2D

var floor1 = preload("res://Floor Layouts/floor_1.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var addedfloor = floor1.instantiate()
	add_child(addedfloor)
	
	$TestLevel.queue_free()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
