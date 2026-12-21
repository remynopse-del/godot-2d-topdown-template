extends Node2D

# Ambient prototype only: deterministic wandering and conversation flavour.
# No stats, rewards, quest state, or LAW-dependent outcomes are created here.

const WAYPOINTS := [Vector2(-150, 34), Vector2(-188, 52), Vector2(-174, 12), Vector2(-132, 2)]
const WALK_SPEED := 22.0

var waypoint_index := 0
var pause_remaining := 1.5
var message_open := false
var wander_enabled := true

func _ready() -> void:
	add_to_group("interactables")
	y_sort_enabled = true
	position = WAYPOINTS[0]
	queue_redraw()

func _process(delta: float) -> void:
	if not wander_enabled or message_open:
		return
	if pause_remaining > 0.0:
		pause_remaining = maxf(0.0, pause_remaining - delta)
		return
	var target: Vector2 = WAYPOINTS[waypoint_index]
	var offset := target - position
	if offset.length() < 2.0:
		waypoint_index = (waypoint_index + 1) % WAYPOINTS.size()
		pause_remaining = 1.0 + float(waypoint_index % 3) * 0.6
		return
	position += offset.normalized() * WALK_SPEED * delta
	queue_redraw()

func interact() -> void:
	message_open = not message_open
	queue_redraw()

func _draw() -> void:
	# Ground shadow and a small original traveller silhouette.
	draw_colored_polygon(PackedVector2Array([Vector2(-10, 7), Vector2(0, 3), Vector2(10, 7), Vector2(0, 11)]), Color(0.08, 0.12, 0.09, 0.42))
	draw_rect(Rect2(-5, -19, 10, 13), Color("#526b76"))
	draw_rect(Rect2(-6, -22, 12, 6), Color("#344b52"))
	draw_rect(Rect2(-4, -29, 8, 8), Color("#c99a70"))
	draw_rect(Rect2(-5, -31, 10, 4), Color("#594333"))
	draw_rect(Rect2(-7, -8, 5, 9), Color("#463e35"))
	draw_rect(Rect2(2, -8, 5, 9), Color("#463e35"))
	draw_rect(Rect2(6, -17, 3, 11), Color("#8b6548"))
	if message_open:
		var box := Rect2(-132, -104, 264, 62)
		draw_rect(box, Color("#18251f", 0.97))
		draw_rect(box, Color("#b8a878"), false, 2.0)
		draw_string(ThemeDB.fallback_font, Vector2(-120, -82), "TRAVELLER", HORIZONTAL_ALIGNMENT_LEFT, 240, 13, Color("#e8d9a7"))
		draw_string(ThemeDB.fallback_font, Vector2(-120, -62), "The paths are quiet today.", HORIZONTAL_ALIGNMENT_LEFT, 240, 11, Color("#e6eadb"))
