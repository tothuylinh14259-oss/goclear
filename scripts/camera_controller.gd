extends Camera2D

@export var move_speed: float = 600.0
@export var zoom_step: float = 0.1
@export var min_zoom: float = 0.5
@export var max_zoom: float = 3.0

var world_size: Vector2 = Vector2.ZERO
var world_ready: bool = false

func _ready() -> void:
	current = true
	# Wait one frame to ensure siblings finished _ready
	await get_tree().process_frame
	var tilemap: TileMap = get_node_or_null("../TileMap")
	if tilemap:
		world_size = tilemap.get_world_pixel_size()
		world_ready = true
		# Start at center of the world
		if world_size != Vector2.ZERO:
			position = world_size * 0.5

func _process(delta: float) -> void:
	var dir := Vector2.ZERO
	if Input.is_key_pressed(Key.W):
		dir.y -= 1
	if Input.is_key_pressed(Key.S):
		dir.y += 1
	if Input.is_key_pressed(Key.A):
		dir.x -= 1
	if Input.is_key_pressed(Key.D):
		dir.x += 1
	if dir != Vector2.ZERO:
		dir = dir.normalized()
		position += dir * move_speed * delta
	_clamp_to_world()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MouseButton.WHEEL_UP:
			_set_zoom(zoom.x - zoom_step)
		elif event.button_index == MouseButton.WHEEL_DOWN:
			_set_zoom(zoom.x + zoom_step)

func _set_zoom(target: float) -> void:
	var z := clamp(target, min_zoom, max_zoom)
	zoom = Vector2(z, z)
	_clamp_to_world()

func _clamp_to_world() -> void:
	if not world_ready or world_size == Vector2.ZERO:
		return
	var half_vp: Vector2 = get_viewport_rect().size * 0.5 * zoom
	var min_pos: Vector2 = half_vp
	var max_pos: Vector2 = world_size - half_vp
	# Handle cases where the world is smaller than the viewport
	var new_pos := position
	if min_pos.x > max_pos.x:
		new_pos.x = world_size.x * 0.5
	else:
		new_pos.x = clamp(new_pos.x, min_pos.x, max_pos.x)
	if min_pos.y > max_pos.y:
		new_pos.y = world_size.y * 0.5
	else:
		new_pos.y = clamp(new_pos.y, min_pos.y, max_pos.y)
	position = new_pos
