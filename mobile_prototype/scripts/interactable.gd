extends Node2D

var message_open := false

func _ready() -> void:
	add_to_group("interactables")
	y_sort_enabled = true
	queue_redraw()

func interact() -> void:
	message_open = not message_open
	queue_redraw()

func _draw() -> void:
	# A simple landmark and first environmental clue. This is narrative-only:
	# it records an observation without granting items or changing game rules.
	draw_colored_polygon(PackedVector2Array([
		Vector2(-20, 10), Vector2(0, 0), Vector2(20, 10), Vector2(0, 20)
	]), Color("#25382c"))
	draw_rect(Rect2(-10, -22, 20, 26), Color("#59675a"))
	draw_rect(Rect2(-7, -25, 14, 5), Color("#8a927b"))
	draw_rect(Rect2(-3, -17, 6, 14), Color("#c0ad70"))
	draw_rect(Rect2(-1, -15, 2, 10), Color("#e0d5a0"))

	if message_open:
		var box := Rect2(-146, -116, 292, 76)
		draw_rect(box, Color("#18251f", 0.97))
		draw_rect(box, Color("#b8a878"), false, 2.0)
		draw_string(ThemeDB.fallback_font, Vector2(-134, -94), "QUIET LEDGER", HORIZONTAL_ALIGNMENT_LEFT, 268, 13, Color("#e8d9a7"))
		draw_string(ThemeDB.fallback_font, Vector2(-134, -74), "Route mark: east. Present path: north.", HORIZONTAL_ALIGNMENT_LEFT, 268, 11, Color("#e6eadb"))
		draw_string(ThemeDB.fallback_font, Vector2(-134, -57), "Discrepancy recorded. Cause unknown.", HORIZONTAL_ALIGNMENT_LEFT, 268, 11, Color("#c5d0bd"))
