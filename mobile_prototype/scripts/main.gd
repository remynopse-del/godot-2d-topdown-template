extends Node2D

const OBSTACLE_SCRIPT = preload("res://scripts/obstacle.gd")
const DETAIL_SCRIPT = preload("res://scripts/forest_detail.gd")
const WAYSTONE_SCRIPT = preload("res://scripts/interactable.gd")
const NPC_SCRIPT = preload("res://scripts/ambient_npc.gd")
const TERRAIN_SCRIPT = preload("res://scripts/terrain_map.gd")
const TREE_POSITIONS := [
	Vector2(-330, -180), Vector2(-245, -245), Vector2(-125, -220),
	Vector2(150, -230), Vector2(285, -165), Vector2(365, -70),
	Vector2(330, 145), Vector2(220, 220), Vector2(-160, 225),
	Vector2(-330, 145), Vector2(-430, 15), Vector2(455, 20),
	Vector2(-260, -370), Vector2(260, -370), Vector2(-260, 370),
	Vector2(260, 370), Vector2(0, -430), Vector2(0, 430)
]
const DETAIL_PLACEMENTS := [
	Vector2(-410, -150), Vector2(-365, -90), Vector2(-300, -300),
	Vector2(-220, -315), Vector2(-95, -290), Vector2(80, -300),
	Vector2(195, -310), Vector2(390, -210), Vector2(420, -115),
	Vector2(390, 95), Vector2(285, 285), Vector2(125, 320),
	Vector2(-80, 300), Vector2(-290, 290), Vector2(-410, 190),
	Vector2(-500, 40), Vector2(490, 40), Vector2(-70, -125),
	Vector2(125, -100), Vector2(245, 60), Vector2(-245, 95),
	Vector2(-180, 15), Vector2(10, 180), Vector2(170, 170)
]

func _ready() -> void:
	y_sort_enabled = true
	_setup_input_actions()
	_spawn_terrain()
	_spawn_ground_details()
	_spawn_obstacles()
	_spawn_world_bounds()
	_spawn_waystone()
	_spawn_ambient_npc()

func _spawn_terrain() -> void:
	var terrain := Node2D.new()
	terrain.name = "Terrain"
	terrain.set_script(TERRAIN_SCRIPT)
	add_child(terrain)
	move_child(terrain, 0)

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

func _spawn_ground_details() -> void:
	for index in range(DETAIL_PLACEMENTS.size()):
		var detail := Node2D.new()
		detail.set_script(DETAIL_SCRIPT)
		detail.position = DETAIL_PLACEMENTS[index]
		detail.detail_type = index % 4
		detail.detail_seed = index * 31 + 7
		detail.z_index = -2
		add_child(detail)

func _spawn_obstacles() -> void:
	for tree_index in range(TREE_POSITIONS.size()):
		var tree_position: Vector2 = TREE_POSITIONS[tree_index]
		var tree := StaticBody2D.new()
		tree.set_script(OBSTACLE_SCRIPT)
		tree.tree_variant = tree_index % 3
		tree.position = tree_position
		var tree_scale := [0.92, 1.0, 1.08][tree_index % 3]
		tree.scale = Vector2.ONE * tree_scale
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
