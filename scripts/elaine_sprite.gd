class_name ElaineSprite
extends Control

const FRAMES: Array[Texture2D] = [
	preload("res://images/characters/spirit_waiting_1.png"),
	preload("res://images/characters/spirit_waiting_2.png"),
	preload("res://images/characters/spirit_waiting_3.png"),
	preload("res://images/characters/spirit_waiting_4.png"),
	preload("res://images/characters/spirit_waiting_5.png"),
]
const IDLE_FPS: float = 1.6
const REST_MIN_SECONDS: float = 40.0
const REST_MAX_SECONDS: float = 65.0

var _sprite: AnimatedSprite2D
var _rest_timer: Timer
var _display_size: Vector2i = Vector2i.ZERO
var _flip_h: bool = false

static func size_for_height(target_height: int) -> Vector2i:
	var source: Vector2 = FRAMES[0].get_size()
	var height: int = maxi(1, target_height)
	var width: int = maxi(1, int(round(source.x * float(height) / source.y)))
	return Vector2i(width, height)

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_sprite = AnimatedSprite2D.new()
	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_sprite.centered = false
	var frames: SpriteFrames = SpriteFrames.new()
	frames.add_animation(&"idle")
	frames.set_animation_loop(&"idle", false)
	frames.set_animation_speed(&"idle", IDLE_FPS)
	for texture: Texture2D in FRAMES:
		frames.add_frame(&"idle", texture)
	_sprite.sprite_frames = frames
	_sprite.animation_finished.connect(_on_animation_finished)
	add_child(_sprite)
	_apply_layout()
	_hold_first_frame()
	_arm_rest()

func setup(target_size: Vector2i, flip_horizontally: bool) -> void:
	_display_size = target_size
	_flip_h = flip_horizontally
	custom_minimum_size = Vector2(float(target_size.x), float(target_size.y))
	size = custom_minimum_size
	_apply_layout()

func _apply_layout() -> void:
	if _sprite == null or FRAMES.is_empty():
		return
	var source: Vector2 = FRAMES[0].get_size()
	if source.x <= 0.0 or source.y <= 0.0:
		return
	var target: Vector2 = Vector2(float(_display_size.x), float(_display_size.y))
	if target.x <= 0.0 or target.y <= 0.0:
		target = source
	_sprite.flip_h = _flip_h
	_sprite.scale = Vector2(target.x / source.x, target.y / source.y)

func _hold_first_frame() -> void:
	if _sprite == null:
		return
	_sprite.animation = &"idle"
	_sprite.frame = 0
	_sprite.pause()

func _arm_rest() -> void:
	if _rest_timer == null:
		_rest_timer = Timer.new()
		_rest_timer.one_shot = true
		_rest_timer.timeout.connect(_on_rest_timeout)
		add_child(_rest_timer)
	_rest_timer.wait_time = randf_range(REST_MIN_SECONDS, REST_MAX_SECONDS)
	_rest_timer.start()

func _on_rest_timeout() -> void:
	if _sprite == null or not is_inside_tree():
		return
	_sprite.animation = &"idle"
	_sprite.frame = 0
	_sprite.play(&"idle")

func _on_animation_finished() -> void:
	_hold_first_frame()
	_arm_rest()
