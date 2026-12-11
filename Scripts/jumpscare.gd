extends Control

@onready var cat = %"Jumpscare cat"
@onready var scream = %"Scream"
var time = 0.0

func _ready():
	scream.play()

func _process(delta):
	time += delta
	cat.position = Vector2(randf_range(-15, 15), randf_range(-15, 15))
	if time > 2.0:
		get_tree().change_scene_to_file("res://Scenes/lose.tscn")
