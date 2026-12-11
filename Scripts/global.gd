extends Node

var right_door_on = false
var left_door_on = false
var current_cam = "Camera1"
var cranks = 0
var crank_cooldown_until = 0

var power = 100.0
var door_drain = 1.0
var cam_drain = 0.25
var main_scene = "res://Scenes/main_game.tscn"
var jumpscare_scene = "res://jumpscare.tscn"

var night_running = true

var cat_start = "Camera1"
var cat_location = "Camera1"
var cat_paths = {
	"Camera1": ["Camera5", "Camera2"],
	"Camera2": ["Camera3", "Camera4"],
	"Camera3": ["Camera4"],
	"Camera5": ["Camera6"],
}
var cat_move_time = 6.0
var cat_move_chance = 0.5
var cat_timer = 0.0

var door_time = 5.0
var leave_time = 3.0
var attack_timer = 0.0
var leave_timer = 0.0
var cat_blocked = false

func _process(delta):
	if not night_running:
		return
	drain_power(delta)
	if cat_at_door():
		handle_door(delta)
	else:
		cat_timer += delta
		if cat_timer >= cat_move_time:
			cat_timer = 0.0
			move_cat()

func cat_at_door():
	return cat_location == "Camera4" or cat_location == "Camera6"

func door_closed():
	if cat_location == "Camera6":
		return left_door_on
	return right_door_on

func move_cat():
	if randf() > cat_move_chance:
		return
	cat_location = cat_paths[cat_location].pick_random()
	if cat_at_door():
		attack_timer = door_time
		cat_blocked = false

func handle_door(delta):
	if not cat_blocked:
		if door_closed():
			cat_blocked = true
			leave_timer = leave_time
		else:
			attack_timer -= delta
			if attack_timer <= 0:
				jumpscare()
	else:
		if not door_closed():
			jumpscare()
			return
		leave_timer -= delta
		if leave_timer <= 0:
			cat_location = cat_start
			cat_blocked = false
			cat_timer = 0.0

func drain_power(delta):
	if power <= 0:
		return
	var drain = 0.0
	if right_door_on:
		drain += door_drain
	if left_door_on:
		drain += door_drain
	if cams_open():
		drain += cam_drain
	power -= drain * delta
	if power <= 0:
		power = 0
		power_out()

func jumpscare():
	night_running = false
	get_tree().change_scene_to_file(jumpscare_scene)

func cams_open():
	var scene = get_tree().current_scene
	return scene != null and scene.name == "Camera"

func power_out():
	right_door_on = false
	left_door_on = false
	if cams_open():
		get_tree().change_scene_to_file(main_scene)

func reset_night():
	right_door_on = false
	left_door_on = false
	current_cam = "Camera1"
	cranks = 0
	crank_cooldown_until = 0
	power = 100.0
	cat_location = cat_start
	cat_timer = 0.0
	cat_blocked = false
	night_running = true
	get_tree().change_scene_to_file(main_scene)
