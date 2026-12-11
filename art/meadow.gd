extends Node2D

var trails: Array[PackedVector2Array] = []
var field: ImageTexture
var bounds: Rect2

func _ready() -> void:
	prepare.call_deferred()

func prepare() -> void:
	var ground := get_parent().find_child("fundo",true,false) as TileMapLayer
	if ground == null: return
	var area := ground.get_used_rect()
	if not area.has_area(): return
	var map_root := get_parent()
	reparent(ground, false)
	var tile_size := Vector2(ground.tile_set.tile_size)
	bounds = Rect2(Vector2(area.position) * tile_size, Vector2(area.size) * tile_size)
	var picture := Image.new()
	if picture.load_webp_from_buffer(FileAccess.get_file_as_bytes("res://art/meadow.webp")) != OK: return
	field = ImageTexture.create_from_image(picture)
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	for node in map_root.find_children("*","Path2D",true,false):
		var path := node as Path2D
		if path.curve == null: continue
		var points := PackedVector2Array()
		for point in path.curve.get_baked_points():
			points.append(to_local(path.to_global(point)))
		if points.size() > 1: trails.append(points)
	queue_redraw()

func _draw() -> void:
	if field == null: return
	draw_texture_rect(field,bounds,false)
	for points in trails:
		for band in [[14.0,"#688465"],[12.0,"#ab9a70"],[10.0,"#dbb988"]]:
			draw_polyline(points,Color(band[1]),band[0],false)
		for i in range(2,points.size()-1,5):
			var spot := points[i].round() + Vector2(sin(i)*3,cos(i)*3).round()
			draw_rect(Rect2(spot,Vector2(2,1)),Color("#e9ca98"))
