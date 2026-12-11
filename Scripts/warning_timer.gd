extends Label

func _process(_delta):
	if Global.cat_at_door() and not Global.cat_blocked:
		var side = "LEFT" if Global.cat_location == "Camera6" else "RIGHT"
		text = "%s DOOR! %d" % [side, ceil(Global.attack_timer)]
	else:
		text = ""
