extends StaticBody2D

func _ready() -> void:
	z_index = 0
	queue_redraw()

func _draw() -> void:
	# Shadow and layered canopy; the trunk collision stays near the ground.
	draw_ellipse(Vector2(0, 9), Vector2(23, 9), Color(0.06, 0.1, 0.07, 0.38))
	draw_rect(Rect2(-6, -2, 12, 22), Color("#573d2a"))
	draw_rect(Rect2(-18, -22, 36, 24), Color("#214d32"))
	draw_rect(Rect2(-15, -29, 30, 17), Color("#2d663b"))
	draw_rect(Rect2(-10, -34, 20, 10), Color("#3b7944"))
	draw_rect(Rect2(-12, -23, 8, 6), Color("#4b8b4b"))
	draw_rect(Rect2(5, -18, 8, 7), Color("#4b8b4b"))
	draw_rect(Rect2(-3, -30, 5, 4), Color("#77a653"))
	draw_rect(Rect2(-20, -2, 40, 4), Color("#183b29"))
