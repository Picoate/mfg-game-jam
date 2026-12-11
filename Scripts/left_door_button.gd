extends Button

@onready var left_door = %"Left door"
@onready var door_sound = %"Door sound"

var off_color: Color
var on_color = Color.DIM_GRAY

func _ready():
	off_color = left_door.color
	pressed.connect(_on_pressed)
	update_door()

func _process(_delta):
	update_door()

func _on_pressed():
	if Global.power <= 0:
		return
	Global.left_door_on = !Global.left_door_on
	door_sound.play()

func update_door():
	if Global.left_door_on:
		left_door.color = on_color
	else:
		left_door.color = off_color
