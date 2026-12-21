extends Node2D

const MAP_HALF := 15
const TILE_SIZE := Vector2i(64, 32)
const ATLAS_COLUMNS := 4
const ATLAS_ROWS := 4

var ground_layer: TileMapLayer
var path_layer: TileMapLayer
var detail_layer: TileMapLayer

func _ready() -> void:
	y_sort_enabled = true
	_build_layers()

func _build_layers() -> void:
	var tile_set := _make_tile_set()
	ground_layer = _make_layer("Ground", tile_set, -20)
	path_layer = _make_layer("Paths", tile_set, -19)
	detail_layer = _make_layer("GroundDetails", tile_set, -18)
	add_child(ground_layer)
	add_child(path_layer)
	add_child(detail_layer)

	var rng := RandomNumberGenerator.new()
	rng.seed = 6142026
	for y in range(-MAP_HALF, MAP_HALF):
		for x in range(-MAP_HALF, MAP_HALF):
			var grass_variant := rng.randi_range(0, 7)
			var atlas := Vector2i(grass_variant % 4, 0 if grass_variant < 4 else 1)
			ground_layer.set_cell(Vector2i(x, y), 0, atlas)
			var path_center := int(round(sin(float(y) * 0.23) * 1.1))
			var on_main_path := abs(x - path_center) <= 1
			var on_cross_path := abs(y - 2) <= 1 and x >= -7 and x <= 8
			if on_main_path or on_cross_path:
				path_layer.set_cell(Vector2i(x, y), 0, Vector2i(rng.randi_range(0, 3), 2))
			if not on_main_path and not on_cross_path and rng.randf() < 0.055:
				detail_layer.set_cell(Vector2i(x, y), 0, Vector2i(rng.randi_range(0, 3), 3))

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
					if nx + ny > 0.97:
						continue
					var edge := nx + ny > 0.82
					image.set_pixel(origin.x + px, origin.y + py, _terrain_color(row, col, edge, rng))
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

func _terrain_color(row: int, variant: int, edge: bool, rng: RandomNumberGenerator) -> Color:
	var noise := rng.randi_range(-9, 9)
	if row == 2:
		var dirt := Color("#98734b")
		if edge:
			dirt = Color("#567044")
		if rng.randf() < 0.10:
			dirt = Color("#b18b5c")
		elif rng.randf() < 0.07:
			dirt = Color("#76583d")
		return dirt.darkened(float(-noise) / 180.0)
	if row == 3:
		if edge or rng.randf() < 0.24:
			return Color("#527444").lightened(float(noise) / 180.0)
		if rng.randf() < 0.18:
			return Color("#777e69")
		return Color("#98734b").darkened(float(-noise) / 180.0)
	var palettes := [Color("#477b43"), Color("#4b8146"), Color("#42753e"), Color("#508548")]
	var base: Color = palettes[variant]
	if edge:
		base = base.darkened(0.16)
	if rng.randf() < 0.13:
		base = Color("#6d9a4e")
	elif rng.randf() < 0.08:
		base = Color("#315c36")
	return base.lightened(float(noise) / 180.0)
