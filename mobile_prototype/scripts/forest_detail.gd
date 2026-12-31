extends Node2D

@export_enum("Grass", "Flowers", "Stone", "Mushroom") var detail_type: int = 0
@export var detail_seed: int = 0

func _ready() -> void:
	queue_redraw()

func _draw() -> void:
	match detail_type:
		0:
			_draw_grass()
		1:
			_draw_flowers()
		2:
			_draw_stone()
		3:
			_draw_mushroom()

func _draw_grass() -> void:
	draw_rect(Rect2(-5, -5, 3, 8), Color("#39703b"))
	draw_rect(Rect2(1, -7, 3, 10), Color("#5a9145"))
	draw_rect(Rect2(4, -3, 2, 6), Color("#79a94d"))
	draw_rect(Rect2(-8, 2, 16, 2), Color(0.08, 0.14, 0.08, 0.2))

func _draw_flowers() -> void:
	draw_rect(Rect2(-1, -7, 2, 9), Color("#39703b"))
	draw_rect(Rect2(-7, -8, 5, 4), Color("#e6d58a"))
	draw_rect(Rect2(2, -12, 5, 4), Color("#d98ab4"))
	draw_rect(Rect2(-2, -13, 4, 4), Color("#f1d7a0"))
	draw_rect(Rect2(-2, -7, 3, 3), Color("#e4b64c"))
	draw_rect(Rect2(-8, 2, 16, 2), Color(0.08, 0.14, 0.08, 0.2))

func _draw_stone() -> void:
	draw_rect(Rect2(-8, -4, 16, 8), Color("#566c70"))
	draw_rect(Rect2(-5, -7, 10, 5), Color("#819294"))
	draw_rect(Rect2(-5, -5, 4, 2), Color("#aab7a9"))
	draw_rect(Rect2(-8, 3, 16, 2), Color(0.08, 0.14, 0.08, 0.2))

func _draw_mushroom() -> void:
	draw_rect(Rect2(-2, -6, 4, 7), Color("#d5c49a"))
	draw_rect(Rect2(-7, -10, 14, 5), Color("#8d526c"))
	draw_rect(Rect2(-4, -12, 8, 3), Color("#b76a84"))
	draw_rect(Rect2(-2, -9, 2, 2), Color("#f1d7a0"))
	draw_rect(Rect2(-7, 2, 14, 2), Color(0.08, 0.14, 0.08, 0.2))
