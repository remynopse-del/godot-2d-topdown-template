extends Node2D

# 30 x 30 diamond grid. The 64 x 32 cell geometry is shared with the
# player movement projection and must not be changed independently.
const MAP_HALF := 15
const TILE_SIZE := Vector2i(64, 32)
const ATLAS_COLUMNS := 4
const ATLAS_ROWS := 4

var ground_layer: TileMapLayer
var water_layer: TileMapLayer
var shore_layer: TileMapLayer
var path_layer: TileMapLayer

func _ready() -> void:
	y_sort_enabled = true
	_build_layers()

func _build_layers() -> void:
	var tile_set := _make_tile_set()
	water_layer = _make_layer("LakeWater", tile_set, -21)
	ground_layer = _make_layer("Ground", tile_set, -22)
	shore_layer = _make_layer("Shoreline", tile_set, -20)
	path_layer = _make_layer("WornPaths", tile_set, -19)
	add_child(water_layer)
	add_child(ground_layer)
	add_child(shore_layer)
	add_child(path_layer)

	var rng := RandomNumberGenerator.new()
	rng.seed = 6142026
	for y in range(-MAP_HALF, MAP_HALF):
		for x in range(-MAP_HALF, MAP_HALF):
			var cell := Vector2i(x, y)
			var grass_variant := rng.randi_range(0, 3)
			ground_layer.set_cell(cell, 0, Vector2i(grass_variant, 0))

			var lake_distance := _lake_distance(x, y)
			if lake_distance <= 1.0:
				var water_variant := rng.randi_range(0, 3)
				water_layer.set_cell(cell, 0, Vector2i(water_variant, 2))
				continue
			elif lake_distance <= 1.34:
				var shore_variant := rng.randi_range(0, 3)
				shore_layer.set_cell(cell, 0, Vector2i(shore_variant, 3))

			var main_path_center := int(round(sin(float(y) * 0.21) * 1.2))
			var on_main_path := abs(x - main_path_center) <= 1 and y >= -12 and y <= 12
			var on_waystone_path := abs(y - 2) <= 1 and x >= -1 and x <= 10
			var on_lake_overlook := abs(y + 1) <= 1 and x >= -7 and x <= -3
			if (on_main_path or on_waystone_path or on_lake_overlook) and lake_distance > 1.34:
				var path_variant := rng.randi_range(0, 3)
				path_layer.set_cell(cell, 0, Vector2i(path_variant, 1))

func _lake_distance(x: int, y: int) -> float:
	# Asymmetric ellipse gives the west/north-west lake a natural shoreline.
	var dx := (float(x) + 7.2) / 5.1
	var dy := (float(y) + 5.5) / 3.9
	return sqrt(dx * dx + dy * dy)

func _make_layer(layer_name: String, tile_set: TileSet, layer_z: int) -> TileMapLayer:
	var layer := TileMapLayer.new()
	layer.name = layer_name
	layer.tile_set = tile_set
	layer.z_index = layer_z
	layer.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	return layer

func _make_tile_set() -> TileSet:
	var image := Image.create(TILE_SIZE.x * ATLAS_COLUMNS, TILE_SIZE.y * ATLAS_ROWS, false, Image.FORMAT_RGBA8)
	image.fill(Color(0, 0, 0, 0))
	var rng := RandomNumberGenerator.new()
	rng.seed = 271828

	for row in range(ATLAS_ROWS):
		for col in range(ATLAS_COLUMNS):
			var origin := Vector2i(col * TILE_SIZE.x, row * TILE_SIZE.y)
			for py in range(TILE_SIZE.y):
				for px in range(TILE_SIZE.x):
					var nx := absf((float(px) - 31.5) / 32.0)
					var ny := absf((float(py) - 15.5) / 16.0)
					var edge_distance := nx + ny
					if edge_distance > 0.97:
						continue
					var edge := edge_distance > 0.84
					image.set_pixel(origin.x + px, origin.y + py, _tile_pixel(row, col, px, py, edge, rng))

	var texture := ImageTexture.create_from_image(image)
	var atlas_source := TileSetAtlasSource.new()
	atlas_source.texture = texture
	atlas_source.texture_region_size = TILE_SIZE
	for y in range(ATLAS_ROWS):
		for x in range(ATLAS_COLUMNS):
			atlas_source.create_tile(Vector2i(x, y))

	var result := TileSet.new()
	result.tile_size = TILE_SIZE
	result.tile_shape = TileSet.TILE_SHAPE_ISOMETRIC
	result.tile_layout = TileSet.TILE_LAYOUT_DIAMOND_RIGHT
	result.add_source(atlas_source, 0)
	return result

func _tile_pixel(row: int, variant: int, px: int, py: int, edge: bool, rng: RandomNumberGenerator) -> Color:
	var noise := rng.randi_range(-7, 7)
	if row == 0:
		var greens := [Color("#477b43"), Color("#4b8146"), Color("#42753e"), Color("#508548")]
		var grass: Color = greens[variant]
		if edge:
			grass = grass.darkened(0.18)
		if rng.randf() < 0.11:
			grass = Color("#6d9a4e")
		elif rng.randf() < 0.06:
			grass = Color("#315c36")
		return grass.lightened(float(noise) / 190.0)
	if row == 1:
		var dirt := Color("#98734b")
		if edge:
			dirt = Color("#76583d")
		if rng.randf() < 0.12:
			dirt = Color("#b18b5c")
		return dirt.lightened(float(noise) / 190.0)
	if row == 2:
		var water := Color("#286b83") if variant % 2 == 0 else Color("#2d7890")
		if edge:
			water = water.darkened(0.18)
		if (py + variant * 3) % 11 == 0 and px % 9 < 5:
			water = Color("#6ab7b4")
		elif (px + py * 2 + variant) % 37 == 0:
			water = Color("#438fa0")
		return water.lightened(float(noise) / 220.0)
	var shore := Color("#9b8761")
	if edge:
		shore = Color("#536f4b")
	if (px + py * 3 + variant) % 19 == 0:
		shore = Color("#b6a276")
	return shore.lightened(float(noise) / 210.0)
