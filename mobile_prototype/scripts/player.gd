extends CharacterBody2D

@export var move_speed: float = 165.0

var facing := Vector2.DOWN
var is_moving := false
var animation_time := 0.0
var nearby_interactable: Node2D
var player_sprite: Sprite2D


func _ready() -> void:
	_load_player_sprite()


func _load_player_sprite() -> void:
	var encoded_file := FileAccess.open("res://assets/player_spritesheet.png.b64", FileAccess.READ)
	if encoded_file == null:
		push_warning("Player spritesheet data was not found; using fallback drawing.")
		return
	var png_bytes := Marshalls.base64_to_raw(encoded_file.get_as_text().strip_edges())
	encoded_file.close()
	var sprite_image := Image.new()
	var image_error := sprite_image.load_png_from_buffer(png_bytes)
	if image_error != OK:
		push_warning("Player spritesheet data could not be decoded; using fallback drawing.")
		return
	player_sprite = Sprite2D.new()
	player_sprite.name = "PlayerSprite"
	player_sprite.texture = ImageTexture.create_from_image(sprite_image)
	player_sprite.hframes = 4
	player_sprite.vframes = 4
	player_sprite.frame = 0
	player_sprite.position = Vector2(0, -15)
	player_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(player_sprite)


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
		animation_time += delta
	is_moving = moving_now
	_update_sprite_frame()

	velocity = iso_direction * move_speed
	move_and_slide()
	_update_nearby_interactable()

	if Input.is_action_just_pressed("interact") and nearby_interactable != null:
		nearby_interactable.interact()


func _update_sprite_frame() -> void:
	if player_sprite == null:
		queue_redraw()
		return
	var direction_row := 0
	if absf(facing.x) > absf(facing.y):
		direction_row = 2 if facing.x > 0.0 else 1
	else:
		direction_row = 3 if facing.y < 0.0 else 0
	var walk_frame := int(floor(animation_time * 8.0)) % 4 if is_moving else 0
	player_sprite.frame = direction_row * 4 + walk_frame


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
	# Ground shadow remains separate so Y-sorting follows the player's feet.
	if player_sprite == null:
		_draw_ellipse(Vector2(0, 8), Vector2(11, 5), Color(0.08, 0.12, 0.09, 0.42))


func _draw_ellipse(center: Vector2, radii: Vector2, color: Color) -> void:
	var points := PackedVector2Array()
	for i in range(16):
		var angle := TAU * float(i) / 16.0
		points.append(center + Vector2(cos(angle) * radii.x, sin(angle) * radii.y))
	draw_colored_polygon(points, color)
