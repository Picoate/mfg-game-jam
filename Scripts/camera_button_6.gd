extends Button

@onready var camera_image = %"Camera image"

@export var cam_name = "CameraButton6"
@export var cam_image: Texture2D

func _ready():
	toggle_mode = true
	pressed.connect(_on_pressed)
	if Global.current_cam == cam_name:
		show_cam()

func _on_pressed():
	Global.current_cam = cam_name
	show_cam()

func show_cam():
	camera_image.texture = cam_image
	button_pressed = true
