extends Control

var progress = 0.0:
	set(value):
		progress = value
		queue_redraw()

func _draw():
	var center = size / 2
	var radius = min(size.x, size.y) / 2
	draw_circle(center, radius, Color(1, 1, 1, 0.25))
	if progress > 0.01:
		var points = PackedVector2Array([center])
		var steps = 32
		for i in steps + 1:
			var angle = -PI / 2 + TAU * progress * i / steps
			points.append(center + Vector2(cos(angle), sin(angle)) * radius)
		draw_colored_polygon(points, Color.WHITE)
