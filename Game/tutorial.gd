extends RichTextLabel
@onready var game = get_parent()
var character : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if game.current_floor == 0:
		await type("welcome to aesthetic ascender!")
		await get_tree().create_timer(2).timeout
		text = ""
		await type("use wasd to move around")
		await get_tree().create_timer(1).timeout
		text = ""
		await type("press w to jump over the wall and attack that slime")
		text = ""
		await type("you can left click, or right click for a special attack!")
		await get_tree().create_timer(1).timeout
		text = ""
		await type("you can also press space to groundslam, or use 2 to use a bow")
		await get_tree().create_timer(2).timeout
		text = ""
		await type("you can left click, or right click for a special attack!")
		await get_tree().create_timer(1).timeout
		text = ""
		await type("jump up those walls to get to that door and...")
		await get_tree().create_timer(2).timeout
		text = ""
		await type("ascend!")
		await get_tree().create_timer(2).timeout
		text = ""
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func type(word):
	character = 0
	for i in (word.length()):
		text += word[character]
		character += 1
		await get_tree().create_timer(0.1).timeout
	character = 0 
