extends TileMap

@export var map_width: int = 50
@export var map_height: int = 50
@export var tile_pixels: int = 64

var grass_source_id: int = -1
var road_source_id: int = -1

func _ready() -> void:
    # Build a minimal TileSet with two tile types at runtime (grass and road)
    var ts: TileSet = TileSet.new()
    ts.tile_size = Vector2i(tile_pixels, tile_pixels)
    
    grass_source_id = _add_colored_tile_source(ts, Color(0.2, 0.8, 0.2, 1.0))
    road_source_id = _add_colored_tile_source(ts, Color(0.5, 0.5, 0.5, 1.0))
    
    tile_set = ts
    
    # Populate a 50x50 map with grass and carve a road across the middle
    for x in range(map_width):
        for y in range(map_height):
            set_cell(0, Vector2i(x, y), grass_source_id, Vector2i(0, 0), 0)
    
    var road_y: int = int(map_height / 2)
    for x in range(map_width):
        set_cell(0, Vector2i(x, road_y), road_source_id, Vector2i(0, 0), 0)

func _add_colored_tile_source(ts: TileSet, color: Color) -> int:
    var img := Image.new()
    img.create(tile_pixels, tile_pixels, false, Image.FORMAT_RGBA8)
    img.fill(color)
    var tex := ImageTexture.create_from_image(img)
    
    var atlas := TileSetAtlasSource.new()
    atlas.texture = tex
    atlas.texture_region_size = Vector2i(tile_pixels, tile_pixels)
    atlas.create_tile(Vector2i(0, 0))
    return ts.add_source(atlas)

func get_world_pixel_size() -> Vector2:
    var used: Rect2i = get_used_rect()
    var ts := tile_set
    var size := Vector2.ZERO
    if ts:
        var tsize: Vector2i = ts.tile_size
        size = Vector2(used.size.x * tsize.x, used.size.y * tsize.y)
    return size
