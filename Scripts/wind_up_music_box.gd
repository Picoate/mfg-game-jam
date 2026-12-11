extends Button

@onready var circle = %"Wind circle"
@onready var label = %"Wind label"
@export var unwind_time = 1.0
@export var cranks_to_win = 11
@export var wind_time = 2.0
@export var cooldown_time = 5.0
@export var win_scene = "res://Scenes/win.tscn"

var holding = false
var progress = 0.0

func _ready():
	button_down.connect(func(): holding = true)
	button_up.connect(func(): holding = false)

func _process(delta):
	if on_cooldown():
		var remaining = (Global.crank_cooldown_until - Time.get_ticks_msec()) / 1000.0
		label.text = "wait %d" % ceil(remaining)
		circle.progress = remaining / cooldown_time
		return

	if holding:
		progress += delta / wind_time
		if progress >= 1.0:
			finish_crank()
	else:
		progress = max(progress - delta / unwind_time, 0.0)

	circle.progress = progress
	label.text = "click & hold  %d/%d" % [Global.cranks, cranks_to_win]

func on_cooldown():
	return Time.get_ticks_msec() < Global.crank_cooldown_until

func finish_crank():
	progress = 0.0
	holding = false
	Global.cranks += 1
	if Global.cranks >= cranks_to_win:
		get_tree().change_scene_to_file(win_scene)
		return
	Global.crank_cooldown_until = Time.get_ticks_msec() + int(cooldown_time * 1000)
