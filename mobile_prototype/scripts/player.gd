extends CharacterBody2D

@export var move_speed: float = 165.0

var facing := Vector2.DOWN
var is_moving := false
var animation_time := 0.0
var nearby_interactable: Node2D


func _physics_process(delta: float) -> void:
	var input_direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	# Convert grid-relative input into 2:1 isometric screen-space movement.
	var iso_direction := Vector2(
		input_direction.x - input_direction.y,
		(input_direction.x + input_direction.y) * 0.5
	)
	if iso_direction.length_squared() > 1.0:
		iso_direction = iso_direction.normalized()

	var moving_now := iso_direction.length_squared() > 0.001
	if moving_now:
		facing = iso_direction
		animation_time += delta * 10.0

	if moving_now != is_moving or moving_now:
		is_moving = moving_now
		queue_redraw()

	velocity = iso_direction * move_speed
	move_and_slide()
	_update_nearby_interactable()

	if Input.is_action_just_pressed("interact") and nearby_interactable != null:
		nearby_interactable.interact()


func _update_nearby_interactable() -> void:
	nearby_interactable = null
	var nearest_distance := 76.0
	for candidate in get_tree().get_nodes_in_group("interactables"):
		if not is_instance_valid(candidate):
			continue
		var distance := global_position.distance_to(candidate.global_position)
		if distance < nearest_distance:
			nearest_distance = distance
			nearby_interactable = candidate


func _draw() -> void:
	_draw_ellipse(Vector2(0, 8), Vector2(11, 5), Color(0.08, 0.12, 0.09, 0.42))

	# A small procedural pixel walk cycle keeps the placeholder readable
	# until the final character spritesheet is ready.
	var stride := int(round(sin(animation_time) * 2.0)) if is_moving else 0
	var lift := 1 if is_moving and sin(animation_time) > 0.0 else 0
	var arm_swing := int(round(sin(animation_time + PI) * 1.0)) if is_moving else 0

	# Pixel adventurer with a readable 3/4 silhouette.
	draw_rect(Rect2(-8, -11, 16, 23), Color("#26352d"))
	draw_rect(Rect2(-6, -10, 12, 7), Color("#e6b77e"))
	draw_rect(Rect2(-7, -12, 14, 4), Color("#593d2b"))
	draw_rect(Rect2(-8, -3, 16, 10), Color("#3d6d9a"))
	draw_rect(Rect2(-8, 4, 16, 3), Color("#d6b45f"))

	# Alternate the feet and arms by a few pixels for a compact walk cycle.
	draw_rect(Rect2(-6 + stride, 7 - lift, 5, 5), Color("#49352d"))
	draw_rect(Rect2(2 - stride, 7 - (1 - lift), 5, 5), Color("#49352d"))

	var eye_x := 2.0 if facing.x >= 0.0 else -4.0
	draw_rect(Rect2(eye_x, -7, 2, 2), Color("#20252a"))
	draw_rect(Rect2(-10, -1 + arm_swing, 2, 7), Color("#e6b77e"))
	draw_rect(Rect2(8, -1 - arm_swing, 2, 7), Color("#e6b77e"))


func _draw_ellipse(center: Vector2, radii: Vector2, color: Color) -> void:
	var points := PackedVector2Array()
	for i in range(16):
		var angle := TAU * float(i) / 16.0
		points.append(center + Vector2(cos(angle) * radii.x, sin(angle) * radii.y))
	draw_colored_polygon(points, color)
