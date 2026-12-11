extends Button

func _ready():
	pressed.connect(_on_pressed)

func _on_pressed():
	if Global.power <= 0:
		return
	get_tree().change_scene_to_file("res://Scenes/camera.tscn")
