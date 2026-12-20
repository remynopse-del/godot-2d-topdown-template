extends CanvasLayer

const JOYSTICK_RADIUS := 58.0
var active_touch := -1
var mouse_dragging := false
var stick_vector := Vector2.ZERO

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			if _is_left_control_area(event.position) and active_touch == -1:
				active_touch = event.index
				_update_stick(event.position)
		elif event.index == active_touch:
			_release_stick()
	elif event is InputEventScreenDrag and event.index == active_touch:
		_update_stick(event.position)
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and _is_left_control_area(event.position):
			mouse_dragging = true
			_update_stick(event.position)
		elif not event.pressed and mouse_dragging:
			mouse_dragging = false
			_release_stick()
	elif event is InputEventMouseMotion and mouse_dragging:
		_update_stick(event.position)

func _is_left_control_area(point: Vector2) -> bool:
	var viewport_size := get_viewport().get_visible_rect().size
	return point.x < viewport_size.x * 0.48 and point.y > viewport_size.y * 0.48

func _stick_center() -> Vector2:
	var viewport_size := get_viewport().get_visible_rect().size
	return Vector2(104.0, viewport_size.y - 104.0)

func _update_stick(point: Vector2) -> void:
	var offset := point - _stick_center()
	stick_vector = offset.limit_length(JOYSTICK_RADIUS) / JOYSTICK_RADIUS
	_apply_direction_actions()
	queue_redraw()

func _apply_direction_actions() -> void:
	_set_action("move_left", stick_vector.x < -0.25)
	_set_action("move_right", stick_vector.x > 0.25)
	_set_action("move_up", stick_vector.y < -0.25)
	_set_action("move_down", stick_vector.y > 0.25)

func _set_action(action_name: String, pressed: bool) -> void:
	if pressed:
		Input.action_press(action_name)
	else:
		Input.action_release(action_name)

func _release_stick() -> void:
	stick_vector = Vector2.ZERO
	_apply_direction_actions()
	active_touch = -1
	queue_redraw()

func _draw() -> void:
	var center := _stick_center()
	draw_circle(center, JOYSTICK_RADIUS, Color(0.05, 0.08, 0.07, 0.38))
	draw_arc(center, JOYSTICK_RADIUS, 0.0, TAU, 48, Color(0.85, 0.9, 0.76, 0.7), 3.0, false)
	draw_circle(center + stick_vector * JOYSTICK_RADIUS, 22.0, Color(0.86, 0.83, 0.67, 0.78))
	draw_string(ThemeDB.fallback_font, Vector2(20, 30), "GREENFIELD  /  MILESTONE 01", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#f1e9c9"))
	draw_string(ThemeDB.fallback_font, Vector2(20, 52), "WASD / ARROWS OR DRAG THE JOYSTICK", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#e0e7ce"))
	var viewport_size := get_viewport().get_visible_rect().size
	draw_string(ThemeDB.fallback_font, Vector2(viewport_size.x - 188, viewport_size.y - 26), "EXPLORE THE CLEARING", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#f1e9c9"))

func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED:
		queue_redraw()
