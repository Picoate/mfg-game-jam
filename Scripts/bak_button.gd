extends Button

@export var click_sound: AudioStream

func _ready():
	pressed.connect(_on_pressed)

func _on_pressed():
	var player = AudioStreamPlayer.new()
	player.stream = click_sound
	add_child(player)
	player.play()
	await player.finished
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
