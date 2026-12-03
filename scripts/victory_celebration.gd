class_name VictoryCelebration
extends Control

const TROPHY_TEXTURE: Texture2D = preload("res://images/victory/trophy.png")
const STAR_TEXTURES: Array[Texture2D] = [
	preload("res://images/victory/star_0.png"),
	preload("res://images/victory/star_1.png"),
	preload("res://images/victory/star_2.png"),
	preload("res://images/victory/star_3.png"),
	preload("res://images/victory/star_4.png"),
	preload("res://images/victory/star_5.png"),
	preload("res://images/victory/star_6.png"),
]
const TROPHY_WIDTH: int = 168
const GROW_STEPS: int = 8
const STEP_SECONDS: float = 0.09
const MAX_STARS: int = 16
const SPARK_START: int = 5

var _trophy_texture: Texture2D
var _star_textures: Array[Texture2D] = []
var _spark_start: int = SPARK_START
var _trophy: TextureRect
var _timer: Timer
var _step: int = 0
var _area: Vector2 = Vector2.ZERO
var _sprites: Array[TextureRect] = []
var _points: Array[Vector2i] = []
var _speeds: Array[Vector2i] = []
var _remaining: Array[int] = []
var _blink: Array[bool] = []

func use_textures(trophy: Texture2D, stars: Array[Texture2D], spark_start: int) -> void:
	_trophy_texture = trophy
	_star_textures = stars
	_spark_start = spark_start

func play(area: Vector2) -> void:
	_area = area
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_anchors_preset(Control.PRESET_TOP_LEFT)
	offset_left = 0.0
	offset_top = 0.0
	offset_right = area.x
	offset_bottom = area.y
	_trophy = TextureRect.new()
	_trophy.texture = _active_trophy()
	_trophy.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_trophy.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_trophy.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_trophy.stretch_mode = TextureRect.STRETCH_SCALE
	add_child(_trophy)
	_step = 1
	_place_trophy(_step)
	_timer = Timer.new()
	_timer.one_shot = false
	_timer.wait_time = STEP_SECONDS
	_timer.timeout.connect(_advance)
	add_child(_timer)
	_timer.start()

func _advance() -> void:
	_step += 1
	if _step <= GROW_STEPS:
		_place_trophy(_step)
	if _step <= GROW_STEPS + 6 and _sprites.size() < MAX_STARS:
		_spawn_star()
		if _sprites.size() < MAX_STARS:
			_spawn_star()
	_move_stars()
	if _step > GROW_STEPS and _sprites.is_empty():
		_timer.stop()

func _place_trophy(step: int) -> void:
	var source: Vector2 = _active_trophy().get_size()
	var width: int = maxi(1, int(round(float(TROPHY_WIDTH) * float(step) / float(GROW_STEPS))))
	var height: int = maxi(1, int(round(source.y * float(width) / source.x)))
	var left: int = int(round((_area.x - float(width)) * 0.5))
	var top: int = int(round((_area.y - float(height)) * 0.5))
	_trophy.offset_left = float(left)
	_trophy.offset_top = float(top)
	_trophy.offset_right = float(left + width)
	_trophy.offset_bottom = float(top + height)

func _spawn_star() -> void:
	var stars: Array[Texture2D] = _active_stars()
	var index: int = randi_range(0, stars.size() - 1)
	var texture: Texture2D = stars[index]
	var star: TextureRect = TextureRect.new()
	star.texture = texture
	star.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	star.mouse_filter = Control.MOUSE_FILTER_IGNORE
	star.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	star.stretch_mode = TextureRect.STRETCH_SCALE
	var star_size: Vector2i = _star_size(texture)
	var origin: Vector2i = _burst_origin()
	var angle: float = randf() * TAU
	var speed: int = randi_range(4, 8)
	var velocity: Vector2i = Vector2i(
		int(round(cos(angle) * float(speed))),
		int(round(sin(angle) * float(speed))) - 1
	)
	if velocity == Vector2i.ZERO:
		velocity = Vector2i(0, -4)
	star.offset_left = float(origin.x)
	star.offset_top = float(origin.y)
	star.offset_right = float(origin.x + star_size.x)
	star.offset_bottom = float(origin.y + star_size.y)
	add_child(star)
	_sprites.append(star)
	_points.append(origin)
	_speeds.append(velocity)
	_remaining.append(randi_range(10, 16))
	_blink.append(index >= _spark_start)

func _active_trophy() -> Texture2D:
	if _trophy_texture == null:
		return TROPHY_TEXTURE
	return _trophy_texture

func _active_stars() -> Array[Texture2D]:
	if _star_textures.is_empty():
		return STAR_TEXTURES
	return _star_textures

func _burst_origin() -> Vector2i:
	var center: Vector2 = Vector2(
		(_trophy.offset_left + _trophy.offset_right) * 0.5,
		(_trophy.offset_top + _trophy.offset_bottom) * 0.5
	)
	var reach_x: int = maxi(8, int((_trophy.offset_right - _trophy.offset_left) * 0.45))
	var reach_y: int = maxi(8, int((_trophy.offset_bottom - _trophy.offset_top) * 0.45))
	return Vector2i(
		int(round(center.x)) + randi_range(-reach_x, reach_x),
		int(round(center.y)) + randi_range(-reach_y, reach_y)
	)

func _star_size(texture: Texture2D) -> Vector2i:
	var source: Vector2 = texture.get_size()
	var longest: float = maxf(source.x, source.y)
	var target: int = 16
	if longest > 180.0:
		target = 40
	elif longest > 100.0:
		target = 22
	var scale: float = float(target) / longest
	return Vector2i(
		maxi(1, int(round(source.x * scale))),
		maxi(1, int(round(source.y * scale)))
	)

func _move_stars() -> void:
	var index: int = _sprites.size() - 1
	while index >= 0:
		_remaining[index] -= 1
		if _remaining[index] <= 0:
			_remove_star(index)
			index -= 1
			continue
		var next: Vector2i = _points[index] + _speeds[index]
		_points[index] = next
		var star: TextureRect = _sprites[index]
		var width: float = star.offset_right - star.offset_left
		var height: float = star.offset_bottom - star.offset_top
		star.offset_left = float(next.x)
		star.offset_top = float(next.y)
		star.offset_right = float(next.x) + width
		star.offset_bottom = float(next.y) + height
		if _blink[index]:
			star.visible = _step % 2 == 0
		index -= 1

func _remove_star(index: int) -> void:
	_sprites[index].queue_free()
	var last: int = _sprites.size() - 1
	if index != last:
		_sprites[index] = _sprites[last]
		_points[index] = _points[last]
		_speeds[index] = _speeds[last]
		_remaining[index] = _remaining[last]
		_blink[index] = _blink[last]
	_sprites.remove_at(last)
	_points.remove_at(last)
	_speeds.remove_at(last)
	_remaining.remove_at(last)
	_blink.remove_at(last)
