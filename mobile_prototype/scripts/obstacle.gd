extends StaticBody2D

@export_range(0, 2) var tree_variant: int = 0

func _ready() -> void:
	z_index = 0
	queue_redraw()

func _draw() -> void:
	_draw_ellipse(Vector2(0, 10), Vector2(25, 9), Color(0.06, 0.1, 0.07, 0.42))
	draw_rect(Rect2(-6, -1, 12, 24), Color("#573d2a"))
	draw_rect(Rect2(-3, 1, 4, 18), Color("#765039"))
	if tree_variant == 1:
		_draw_round_canopy()
	elif tree_variant == 2:
		_draw_tall_canopy()
	else:
		_draw_broad_canopy()

func _draw_broad_canopy() -> void:
	draw_rect(Rect2(-21, -23, 42, 25), Color("#183f2b"))
	draw_rect(Rect2(-17, -31, 34, 22), Color("#245735"))
	draw_rect(Rect2(-11, -39, 22, 15), Color("#326b3d"))
	draw_rect(Rect2(-25, -19, 14, 15), Color("#245735"))
	draw_rect(Rect2(11, -22, 14, 15), Color("#204a30"))
	draw_rect(Rect2(-15, -29, 8, 6), Color("#4b8b4b"))
	draw_rect(Rect2(6, -34, 9, 7), Color("#4b8b4b"))
	draw_rect(Rect2(-4, -38, 6, 4), Color("#77a653"))
	draw_rect(Rect2(-19, -12, 6, 4), Color("#6a994d"))
	draw_rect(Rect2(13, -15, 5, 4), Color("#5b9147"))
	draw_rect(Rect2(-8, -21, 4, 3), Color("#83ad57"))

func _draw_round_canopy() -> void:
	draw_rect(Rect2(-18, -27, 36, 26), Color("#173d2b"))
	draw_rect(Rect2(-15, -35, 30, 22), Color("#28613a"))
	draw_rect(Rect2(-10, -41, 20, 15), Color("#3d7844"))
	draw_rect(Rect2(-22, -22, 12, 15), Color("#245735"))
	draw_rect(Rect2(10, -22, 12, 15), Color("#245735"))
	draw_rect(Rect2(-11, -33, 7, 5), Color("#6a994d"))
	draw_rect(Rect2(5, -37, 7, 5), Color("#5b9147"))
	draw_rect(Rect2(-3, -41, 5, 3), Color("#91b85d"))

func _draw_tall_canopy() -> void:
	draw_rect(Rect2(-16, -30, 32, 31), Color("#173d2b"))
	draw_rect(Rect2(-13, -40, 26, 25), Color("#245735"))
	draw_rect(Rect2(-9, -47, 18, 18), Color("#326b3d"))
	draw_rect(Rect2(-19, -24, 10, 15), Color("#204a30"))
	draw_rect(Rect2(9, -26, 10, 16), Color("#204a30"))
	draw_rect(Rect2(-9, -39, 6, 5), Color("#6a994d"))
	draw_rect(Rect2(4, -44, 6, 5), Color("#4b8b4b"))
	draw_rect(Rect2(-3, -47, 5, 3), Color("#91b85d"))

func _draw_ellipse(center: Vector2, radii: Vector2, color: Color) -> void:
	var points := PackedVector2Array()
	for i in range(16):
		var angle := TAU * float(i) / 16.0
		points.append(center + Vector2(cos(angle) * radii.x, sin(angle) * radii.y))
	draw_colored_polygon(points, color)
