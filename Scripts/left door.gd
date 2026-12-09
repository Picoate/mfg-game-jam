extends Node2D

# Reference both ColorRect nodes inside your CanvasLayer
@onready var left_door: ColorRect = $"CanvasLayer/Left door"
@onready var right_door: ColorRect = $"CanvasLayer/Right door"

# Track the state of each door separately
var is_left_open: bool = false
var is_right_open: bool = false

func _on_left_door_button_pressed() -> void:
	is_left_open = !is_left_open
	if is_left_open:
		left_door.color = Color.BLACK
	else:
		left_door.color = Color.DIM_GRAY

func _on_right_door_button_pressed() -> void:
	is_right_open = !is_right_open
	if is_right_open:
		right_door.color = Color.BLACK
	else:
		right_door.color = Color.DIM_GRAY
