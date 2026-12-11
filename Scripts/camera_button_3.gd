extends Button

@onready var camera_image = %"Camera image"
@onready var cam_cat = %"Cam cat"

@export var cam_image: Texture2D
@export var cat_position = Vector2(500, 200)
@export var cat_size = Vector2(200, 250)
@export var click_sound: AudioStream

var cam_name = ""
var click_player = AudioStreamPlayer.new()

func _ready():
	cam_name = name.replace("Button", "")
	toggle_mode = true
	click_player.stream = click_sound
	add_child(click_player)
	pressed.connect(_on_pressed)
	if Global.current_cam == cam_name:
		show_cam()

func _process(_delta):
	if Global.current_cam == cam_name:
		show_cam()

func _on_pressed():
	click_player.play()
	Global.current_cam = cam_name
	show_cam()

func show_cam():
	camera_image.texture = cam_image
	cam_cat.visible = Global.cat_location == cam_name
	cam_cat.position = cat_position
	cam_cat.size = cat_size
	button_pressed = true
