class_name Slime
extends ElementEntity

signal wiggled

const EARTH_FRAMES: Array[Texture2D] = [
	preload("res://images/slimes/earth_0.png"),
	preload("res://images/slimes/earth_1.png"),
	preload("res://images/slimes/earth_2.png"),
	preload("res://images/slimes/earth_3.png"),
]
const EARTH_HIT_FRAMES: Array[Texture2D] = [
	preload("res://images/slimes/earth_hit_0.png"),
	preload("res://images/slimes/earth_hit_1.png"),
	preload("res://images/slimes/earth_hit_2.png"),
	preload("res://images/slimes/earth_hit_3.png"),
]

const BLINK_MIN_SECONDS: float = 2.0
const BLINK_MAX_SECONDS: float = 7.0
const BLINK_FPS: float = 8.0
const HIT_FPS: float = 8.0

@onready var _sprite: AnimatedSprite2D = $Sprite

var _blink_timer: Timer

func _ready() -> void:
	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_sprite.centered = true
	_sprite.flip_h = true
	_blink_timer = Timer.new()
	_blink_timer.one_shot = true
	_blink_timer.timeout.connect(_on_blink_timeout)
	add_child(_blink_timer)
	_sprite.animation_finished.connect(_on_animation_finished)
	if element != ElementKind.Id.NONE:
		_apply_frames()

func setup(next_element: ElementKind.Id) -> void:
	super.setup(next_element)
	if is_node_ready():
		_apply_frames()

func fit_to_cell(cell_size: int) -> void:
	if _sprite.sprite_frames == null:
		return
	var texture: Texture2D = _sprite.sprite_frames.get_frame_texture(&"idle", 0)
	var largest: float = _content_span(texture)
	if largest <= 0.0:
		return
	var factor: float = float(cell_size) / largest
	_sprite.scale = Vector2(factor, factor)

func _content_span(texture: Texture2D) -> float:
	if texture == null:
		return 0.0
	var image: Image = texture.get_image()
	if image == null:
		return maxf(texture.get_size().x, texture.get_size().y)
	var bounds: Rect2i = image.get_used_rect()
	if bounds.size.x <= 0 or bounds.size.y <= 0:
		return maxf(texture.get_size().x, texture.get_size().y)
	return float(maxi(bounds.size.x, bounds.size.y))

func _apply_frames() -> void:
	var textures: Array[Texture2D] = _textures_for(element)
	if textures.is_empty():
		return
	var frames: SpriteFrames = SpriteFrames.new()
	frames.add_animation(&"idle")
	frames.set_animation_loop(&"idle", false)
	frames.set_animation_speed(&"idle", BLINK_FPS)
	for texture: Texture2D in textures:
		frames.add_frame(&"idle", texture)
	frames.add_animation(&"hit")
	frames.set_animation_loop(&"hit", false)
	frames.set_animation_speed(&"hit", HIT_FPS)
	for hit_texture: Texture2D in _hit_textures_for(element):
		frames.add_frame(&"hit", hit_texture)
	_sprite.sprite_frames = frames
	_show_open_eyes()
	_arm_blink()

func _textures_for(_element_id: ElementKind.Id) -> Array[Texture2D]:
	return EARTH_FRAMES

func _hit_textures_for(_element_id: ElementKind.Id) -> Array[Texture2D]:
	return EARTH_HIT_FRAMES

func play_hit() -> void:
	if _sprite.sprite_frames == null or not _sprite.sprite_frames.has_animation(&"hit"):
		return
	_blink_timer.stop()
	_sprite.play(&"hit")

func _show_open_eyes() -> void:
	_sprite.animation = &"idle"
	_sprite.frame = 0
	_sprite.pause()

func _arm_blink() -> void:
	_blink_timer.wait_time = randf_range(BLINK_MIN_SECONDS, BLINK_MAX_SECONDS)
	_blink_timer.start()

func _on_blink_timeout() -> void:
	if _sprite.sprite_frames == null:
		return
	if _sprite.animation == &"hit" and _sprite.is_playing():
		return
	wiggled.emit()
	_sprite.play(&"idle")

func _on_animation_finished() -> void:
	_show_open_eyes()
	_arm_blink()
