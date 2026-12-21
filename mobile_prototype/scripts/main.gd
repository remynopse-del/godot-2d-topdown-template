extends Node2D

const OBSTACLE_SCRIPT = preload("res://scripts/obstacle.gd")
const WAYSTONE_SCRIPT = preload("res://scripts/interactable.gd")
const NPC_SCRIPT = preload("res://scripts/ambient_npc.gd")
const GRID_HALF := 16
const TILE_HALF_WIDTH := 32.0
const TILE_HALF_HEIGHT := 16.0
const TREE_POSITIONS := [
	Vector2(-330, -180), Vector2(-245, -245), Vector2(-125, -220),
	Vector2(150, -230), Vector2(285, -165), Vector2(365, -70),
	Vector2(330, 145), Vector2(220, 220), Vector2(-160, 225),
	Vector2(-330, 145), Vector2(-430, 15), Vector2(455, 20),
	Vector2(-260, -370), Vector2(260, -370), Vector2(-260, 370),
	Vector2(260, 370), Vector2(0, -430), Vector2(0, 430)
]

func _ready() -> void:
	y_sort_enabled = true
	_setup_input_actions()
	_spawn_obstacles()
	_spawn_world_bounds()
	_spawn_waystone()
	_spawn_ambient_npc()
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
	_add_key_action("interact", KEY_E)
	_add_key_action("interact", KEY_SPACE)

func _add_key_action(action_name: String, keycode: Key) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name, 0.2)
	var event := InputEventKey.new()
	event.physical_keycode = keycode
	InputMap.action_add_event(action_name, event)

func _spawn_waystone() -> void:
	var waystone := Node2D.new()
	waystone.set_script(WAYSTONE_SCRIPT)
	waystone.position = Vector2(88, 0)
	add_child(waystone)

func _spawn_ambient_npc() -> void:
	var npc := Node2D.new()
	npc.set_script(NPC_SCRIPT)
	npc.position = Vector2(-150, 34)
	add_child(npc)

func _spawn_obstacles() -> void:
	for tree_position in TREE_POSITIONS:
		var tree := StaticBody2D.new()
		tree.set_script(OBSTACLE_SCRIPT)
		tree.position = tree_position
		var collider := CollisionShape2D.new()
		var shape := RectangleShape2D.new()
		shape.size = Vector2(22, 18)
		collider.shape = shape
		collider.position = Vector2(0, 8)
		tree.add_child(collider)
		add_child(tree)

func _spawn_world_bounds() -> void:
	var corners := [
		Vector2(0, -512), Vector2(1024, 0),
		Vector2(0, 512), Vector2(-1024, 0)
	]
	for i in range(corners.size()):
		_add_wall(corners[i], corners[(i + 1) % corners.size()])

func _add_wall(point_a: Vector2, point_b: Vector2) -> void:
	var wall := StaticBody2D.new()
	wall.position = (point_a + point_b) * 0.5
	var collider := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	var edge := point_b - point_a
	shape.size = Vector2(edge.length(), 24.0)
	collider.shape = shape
	collider.rotation = edge.angle()
	wall.add_child(collider)
	add_child(wall)

func _draw() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 6142026
	for grid_y in range(-GRID_HALF + 1, GRID_HALF):
		for grid_x in range(-GRID_HALF + 1, GRID_HALF):
			var center := Vector2(
				(grid_x - grid_y) * TILE_HALF_WIDTH,
				(grid_x + grid_y) * TILE_HALF_HEIGHT
			)
			var shade := rng.randi_range(0, 4)
			var grass: Color = [Color("#477b43"), Color("#4b8146"), Color("#42753e"), Color("#508548"), Color("#477b43")][shade]
			var points := PackedVector2Array([
				center + Vector2(0, -TILE_HALF_HEIGHT),
				center + Vector2(TILE_HALF_WIDTH, 0),
				center + Vector2(0, TILE_HALF_HEIGHT),
				center + Vector2(-TILE_HALF_WIDTH, 0)
			])
			draw_colored_polygon(points, grass)

			var on_path := abs(grid_x) <= 1 or abs(grid_y) <= 1
			var near_spawn := abs(grid_x) <= 2 and abs(grid_y) <= 2
			# Deterministic decorative details based on the Gmail visual reference.
			if not on_path and not near_spawn:
				var detail_roll := rng.randf()
				if detail_roll < 0.15:
					var tuft := center + Vector2(rng.randi_range(-13, 13), rng.randi_range(-7, 7))
					draw_rect(Rect2(tuft + Vector2(-2, 0), Vector2(2, 4)), Color("#315c36"))
					draw_rect(Rect2(tuft + Vector2(1, -2), Vector2(2, 5)), Color("#6d9a4e"))
					draw_rect(Rect2(tuft + Vector2(4, 0), Vector2(2, 3)), Color("#477b43"))
				elif detail_roll < 0.19:
					var stone := center + Vector2(rng.randi_range(-12, 12), rng.randi_range(-6, 6))
					draw_rect(Rect2(stone + Vector2(-3, 1), Vector2(7, 3)), Color("#263b32", 0.45))
					draw_rect(Rect2(stone + Vector2(-2, -1), Vector2(5, 3)), Color("#68756a"))
					draw_rect(Rect2(stone + Vector2(-1, -1), Vector2(2, 1)), Color("#9aa18b"))

			if on_path:
				draw_colored_polygon(points, Color("#9a794e"))
				draw_line(center + Vector2(-20, 0), center + Vector2(20, 0), Color("#b18c5a"), 2.0)
			if near_spawn:
				draw_colored_polygon(points, Color("#5d8b4c"))

	# Dark edge accents make the compact playable diamond easy to read.
	draw_line(Vector2(0, -512), Vector2(1024, 0), Color("#254c31"), 8.0)
	draw_line(Vector2(1024, 0), Vector2(0, 512), Color("#254c31"), 8.0)
	draw_line(Vector2(0, 512), Vector2(-1024, 0), Color("#254c31"), 8.0)
	draw_line(Vector2(-1024, 0), Vector2(0, -512), Color("#254c31"), 8.0)
