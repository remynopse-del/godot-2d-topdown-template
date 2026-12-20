extends CharacterBody2D

@export var move_speed: float = 165.0
var facing := Vector2.DOWN

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if direction.length_squared() > 1.0:
		direction = direction.normalized()
	if direction != Vector2.ZERO:
		facing = direction
		queue_redraw()
	velocity = direction * move_speed
	move_and_slide()

func _draw() -> void:
	# Pixel-style adventurer: outline, hair, face, tunic, belt and boots.
	draw_rect(Rect2(-8, -11, 16, 23), Color("#26352d"))
	draw_rect(Rect2(-6, -10, 12, 7), Color("#e6b77e"))
	draw_rect(Rect2(-7, -12, 14, 4), Color("#593d2b"))
	draw_rect(Rect2(-8, -3, 16, 10), Color("#3d6d9a"))
	draw_rect(Rect2(-8, 4, 16, 3), Color("#d6b45f"))
	draw_rect(Rect2(-6, 7, 5, 5), Color("#49352d"))
	draw_rect(Rect2(2, 7, 5, 5), Color("#49352d"))
	var eye_x := 2.0 if facing.x >= 0.0 else -4.0
	draw_rect(Rect2(eye_x, -7, 2, 2), Color("#20252a"))
	draw_rect(Rect2(-10, -1, 2, 7), Color("#e6b77e"))
	draw_rect(Rect2(8, -1, 2, 7), Color("#e6b77e"))
