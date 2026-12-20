extends Node2D

const OBSTACLE_SCRIPT = preload("res://scripts/obstacle.gd")

const WORLD_HALF_SIZE := 1024.0
const TILE_SIZE := 32
const TREE_POSITIONS := [
	Vector2(-330, -245), Vector2(-245, -325), Vector2(-125, -300),
	Vector2(150, -310), Vector2(285, -240), Vector2(365, -115),
	Vector2(330, 205), Vector2(220, 315), Vector2(-160, 315),
	Vector2(-330, 220), Vector2(-430, 25), Vector2(455, 35),
	Vector2(-520, -390), Vector2(520, -390), Vector2(-540, 390),
	Vector2(530, 390), Vector2(0, -470), Vector2(0, 470)
]

func _ready() -> void:
	_setup_input_actions()
	_spawn_obstacles()
	_spawn_world_bounds()
	queue_redraw()

func _setup_input_actions() -> void:
	_add_key_action("move_left", KEY_A)
	_add_key_action("move_left", KEY_LEFT)
	_add_key_action("move_right", KEY_D)
	_add_key_action("move_right", KEY_RIGHT)
	_add_key_action("move_up", KEY_W)
	_add_key_action("move_up", KEY_UP)
	_add_key_action("move_down", KEY_S)
	_add_key_action("move_down", KEY_DOWN)

func _add_key_action(action_name: String, keycode: Key) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name, 0.2)
	var event := InputEventKey.new()
	event.physical_keycode = keycode
	InputMap.action_add_event(action_name, event)

func _spawn_obstacles() -> void:
	for tree_position in TREE_POSITIONS:
		var tree := StaticBody2D.new()
		tree.set_script(OBSTACLE_SCRIPT)
		tree.position = tree_position
		var collider := CollisionShape2D.new()
		var shape := RectangleShape2D.new()
		shape.size = Vector2(22, 20)
		collider.shape = shape
		collider.position = Vector2(0, 7)
		tree.add_child(collider)
		add_child(tree)

func _spawn_world_bounds() -> void:
	_add_wall(Vector2(0, -WORLD_HALF_SIZE), Vector2(WORLD_HALF_SIZE * 2.0, 32))
	_add_wall(Vector2(0, WORLD_HALF_SIZE), Vector2(WORLD_HALF_SIZE * 2.0, 32))
	_add_wall(Vector2(-WORLD_HALF_SIZE, 0), Vector2(32, WORLD_HALF_SIZE * 2.0))
	_add_wall(Vector2(WORLD_HALF_SIZE, 0), Vector2(32, WORLD_HALF_SIZE * 2.0))

func _add_wall(wall_position: Vector2, wall_size: Vector2) -> void:
	var wall := StaticBody2D.new()
	wall.position = wall_position
	var collider := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = wall_size
	collider.shape = shape
	wall.add_child(collider)
	add_child(wall)

func _draw() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 6142026
	for y in range(-1024, 1024, TILE_SIZE):
		for x in range(-1024, 1024, TILE_SIZE):
			var shade := rng.randi_range(0, 4)
			var grass := Color("#477b43")
			if shade == 1:
				grass = Color("#4b8146")
			elif shade == 2:
				grass = Color("#42753e")
			elif shade == 3:
				grass = Color("#508548")
			draw_rect(Rect2(x, y, TILE_SIZE, TILE_SIZE), grass)
			if rng.randf() < 0.18:
				draw_rect(Rect2(x + rng.randi_range(4, 25), y + rng.randi_range(5, 25), 2, 4), Color("#6a9950"))

	# Two broad dirt trails meet at the starting clearing.
	draw_rect(Rect2(-WORLD_HALF_SIZE, -58, WORLD_HALF_SIZE * 2.0, 116), Color("#9a794e"))
	draw_rect(Rect2(-58, -WORLD_HALF_SIZE, 116, WORLD_HALF_SIZE * 2.0), Color("#9a794e"))
	for x in range(-992, 1024, 32):
		draw_rect(Rect2(x, -18, 14, 3), Color("#b18c5a"))
	for y in range(-992, 1024, 32):
		draw_rect(Rect2(-18, y, 3, 14), Color("#b18c5a"))

	# A small clearing around the spawn point.
	draw_rect(Rect2(-82, -82, 164, 164), Color("#568449"))
	draw_rect(Rect2(-76, -76, 152, 152), Color("#5d8b4c"))
	draw_rect(Rect2(-WORLD_HALF_SIZE, -WORLD_HALF_SIZE, WORLD_HALF_SIZE * 2.0, 8), Color("#254c31"))
	draw_rect(Rect2(-WORLD_HALF_SIZE, WORLD_HALF_SIZE - 8, WORLD_HALF_SIZE * 2.0, 8), Color("#254c31"))
