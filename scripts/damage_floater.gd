class_name DamageFloater
extends Node2D

const POP_SIZES: Array[int] = [22, 18, 16]
const RISE_PIXELS: int = 2
const HOLD_STEPS: int = 8
const FADE_STEPS: int = 5
const STEP_SECONDS: float = 0.045
const CRITICAL_COLOR: Color = Color(1.0, 0.82, 0.2, 1.0)
const HIT_COLOR: Color = Color(0.96, 0.97, 1.0, 1.0)
const MISS_COLOR: Color = Color(0.75, 0.76, 0.82, 1.0)

var _label: Label
var _step: int = 0

func play(amount: int) -> void:
	_begin(str(amount), _color_for(amount))

func play_critical(amount: int) -> void:
	_begin(str(amount), CRITICAL_COLOR)

func play_mark(mark: String) -> void:
	_begin(mark, MISS_COLOR)

func _begin(text: String, color: Color) -> void:
	_label = Label.new()
	_label.text = text
	_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_label.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_label.add_theme_font_size_override("font_size", POP_SIZES[0])
	_label.add_theme_color_override("font_color", color)
	_label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 1))
	_label.add_theme_constant_override("outline_size", 3)
	var box: Vector2 = Vector2(52.0, 28.0)
	_label.position = Vector2(-box.x * 0.5, -box.y)
	_label.size = box
	add_child(_label)
	var timer: Timer = Timer.new()
	timer.wait_time = STEP_SECONDS
	timer.timeout.connect(_advance)
	add_child(timer)
	timer.start()

func _color_for(amount: int) -> Color:
	if amount >= 5:
		return CRITICAL_COLOR
	if amount <= 0:
		return MISS_COLOR
	return HIT_COLOR

func _advance() -> void:
	_step += 1
	if _step < POP_SIZES.size():
		_label.add_theme_font_size_override("font_size", POP_SIZES[_step])
	position = Vector2(position.x, position.y - float(RISE_PIXELS))
	var fade_start: int = POP_SIZES.size() + HOLD_STEPS
	if _step < fade_start:
		return
	var faded: int = _step - fade_start + 1
	modulate.a = maxf(0.0, 1.0 - float(faded) / float(FADE_STEPS))
	if modulate.a <= 0.0:
		queue_free()
