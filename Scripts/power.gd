extends Label

func _process(_delta):
	text = "Power: %d%%" % ceil(Global.power)
