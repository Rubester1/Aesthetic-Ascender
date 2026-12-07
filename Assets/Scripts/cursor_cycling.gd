extends Node

#cursor 0 - 
#cursor 1 - Frutiger Aero
#cursor 2 - Weirdcore/Dreamcore
#cursor 3 - 
#cursor 4 - Minimalist

@export var cursors: Array[Texture2D] = [] #drag cursors into this
@export var hotspot := Vector2.ZERO #cursor clicks here

var cindex := 0
var ctimer: Timer

func _ready() -> void:
	if cursors.is_empty():
		push_warning("No cursor assigned")
		return
	ctimer = Timer.new()
	ctimer.wait_time = 15.0
	ctimer.autostart = true
	ctimer.timeout.connect(next_cursor)
	add_child(ctimer)
	
	apply_cursor()
	
func next_cursor() -> void:
	if cursors.is_empty():
		return
	cindex = (cindex + 1) % cursors.size()
	apply_cursor()

func set_cursor(i: int) -> void:
	if cursors.is_empty():
		return
	cindex = i
	apply_cursor()

func apply_cursor() -> void:
	Input.set_custom_mouse_cursor(cursors[cindex], Input.CURSOR_ARROW, hotspot)



#Note:
#So in main menu start cycling thru CursorNode.ctimer.start()
#out of it stop it thru CursorNode.ctimer.stop()
#set it per level with CursorNode.set_cursor(#)
