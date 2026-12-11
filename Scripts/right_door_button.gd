extends Button

@onready var right_door = %"Right door"
@onready var door_sound = %"Door sound"

var off_color: Color
var on_color = Color.DIM_GRAY

func _ready():
	off_color = right_door.color
	pressed.connect(_on_pressed)
	update_door()

func _process(_delta):
	update_door()

func _on_pressed():
	if Global.power <= 0:
		return
	Global.right_door_on = !Global.right_door_on
	door_sound.play()

func update_door():
	if Global.right_door_on:
		right_door.color = on_color
	else:
		right_door.color = off_color
