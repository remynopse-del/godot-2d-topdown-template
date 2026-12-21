extends StaticBody2D

func _ready() -> void:
	z_index = 0
	queue_redraw()

func _draw() -> void:
	# Shadow and trunk are kept low so the player sorts naturally around trees.
	_draw_ellipse(Vector2(0, 10), Vector2(25, 9), Color(0.06, 0.1, 0.07, 0.42))
	draw_rect(Rect2(-6, -1, 12, 24), Color("#573d2a"))
	draw_rect(Rect2(-3, 1, 4, 18), Color("#765039"))
	# Layered canopy: dark silhouette, midtone lobes and pixel highlights.
	draw_rect(Rect2(-19, -23, 38, 25), Color("#183f2b"))
	draw_rect(Rect2(-16, -30, 32, 21), Color("#245735"))
	draw_rect(Rect2(-11, -36, 22, 13), Color("#326b3d"))
	draw_rect(Rect2(-22, -19, 13, 14), Color("#245735"))
	draw_rect(Rect2(9, -22, 14, 15), Color("#204a30"))
	draw_rect(Rect2(-14, -27, 8, 6), Color("#4b8b4b"))
	draw_rect(Rect2(5, -31, 9, 7), Color("#4b8b4b"))
	draw_rect(Rect2(-4, -35, 6, 4), Color("#77a653"))
	draw_rect(Rect2(-18, -11, 6, 4), Color("#6a994d"))
	draw_rect(Rect2(12, -15, 5, 4), Color("#5b9147"))
	draw_rect(Rect2(-8, -19, 4, 3), Color("#83ad57"))
	draw_rect(Rect2(-20, -2, 40, 4), Color("#183b29"))

func _draw_ellipse(center: Vector2, radii: Vector2, color: Color) -> void:
	var points := PackedVector2Array()
	for i in range(16):
		var angle := TAU * float(i) / 16.0
		points.append(center + Vector2(cos(angle) * radii.x, sin(angle) * radii.y))
	draw_colored_polygon(points, color)
