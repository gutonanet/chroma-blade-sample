class_name SpiritDialogue
extends Control

const BOX_TEXTURE: Texture2D = preload("res://images/hud/dialog_box.png")

const OPEN_SECONDS: float = 0.16
const OPEN_STEP_COUNT: int = 4
const HEIGHT_BOOST: int = 40
const SPEAKER_FONT_SIZE: int = 14
const MIN_SPEAKER_FONT_SIZE: int = 11
const TEXT_FONT_SIZE: int = 16
const MIN_TEXT_FONT_SIZE: int = 13
const TEXT_LINE_SPACING: int = 2

const _SPEAKER_COLOR: Color = Color(0.965, 0.898, 0.482, 1.0)
const _TEXT_COLOR: Color = Color(0.976, 0.969, 0.945, 1.0)
const _OUTLINE_COLOR: Color = Color(0.063, 0.031, 0.075, 1.0)
const _SHADOW_COLOR: Color = Color(0.039, 0.020, 0.059, 0.85)

# Slice coords inside images/hud/dialog_box.png (2648x873) keeping borders intact.
const _SLICE_TOP_PX: int = 350
const _SLICE_MID_PX: int = 40
const _SLICE_BOT_Y: int = 390
const _SLICE_BOT_PX: int = 483

# Normalized bounds inside images/hud/dialog_box.png (2648x873).
const _NAME_LEFT: float = 0.098
const _NAME_TOP: float = 0.042
const _NAME_RIGHT: float = 0.261
const _NAME_BOTTOM: float = 0.208
const _BODY_LEFT: float = 0.088
const _BODY_TOP: float = 0.246
const _BODY_RIGHT: float = 0.868
const _BODY_BOTTOM_PAD: float = 0.175

var line_keys: Array[StringName] = [
	&"dialogue.spirit.1",
	&"dialogue.spirit.2",
	&"dialogue.spirit.3",
	&"dialogue.spirit.4",
	&"dialogue.spirit.5",
]
var speaker_name: String = ""
var tail_points_right: bool = true

var _line_index: int = 0
var _frame_top: TextureRect
var _frame_mid: TextureRect
var _frame_bot: TextureRect
var _speaker_label: Label
var _label: Label
var _opening: bool = false
var _open_elapsed: float = 0.0
var _shown_step: int = -1
var _final_left: float = 0.0
var _final_top: float = 0.0
var _final_right: float = 0.0
var _final_bottom: float = 0.0
var _base_height: int = 1
var _text_font_size: int = TEXT_FONT_SIZE

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_build_box()
	_speaker_label.visible = false
	_label.visible = false
	_show_current_line()

func play_open() -> void:
	_final_left = offset_left
	_final_top = offset_top
	_final_right = offset_right
	_final_bottom = offset_bottom
	_speaker_label.visible = false
	_label.visible = false
	_opening = true
	_open_elapsed = 0.0
	_shown_step = -1
	_apply_open_step(0)

func is_opening() -> bool:
	return _opening

func is_on_last_line() -> bool:
	return _line_index >= line_keys.size() - 1

func advance() -> void:
	if _opening or is_on_last_line():
		return
	_line_index += 1
	_show_current_line()

func _process(delta: float) -> void:
	if not _opening:
		return
	_open_elapsed += delta
	var progress: float = clampf(_open_elapsed / OPEN_SECONDS, 0.0, 1.0)
	var step: int = int(floor(progress * float(OPEN_STEP_COUNT)))
	if progress >= 1.0:
		step = OPEN_STEP_COUNT
	if step == _shown_step:
		return
	_shown_step = step
	_apply_open_step(step)
	if step < OPEN_STEP_COUNT:
		return
	_opening = false
	_speaker_label.visible = not speaker_name.is_empty()
	_label.visible = true
	_show_current_line()

func configure(width: int) -> int:
	var texture_size: Vector2 = BOX_TEXTURE.get_size()
	_base_height = maxi(1, int(round(float(width) * texture_size.y / texture_size.x)))
	var height: int = _base_height + HEIGHT_BOOST
	custom_minimum_size = Vector2(float(width), float(height))
	size = custom_minimum_size
	_layout_regions(float(width), float(height))
	_fit_speaker_font_size()
	_show_current_line()
	return height

func _make_slice_rect(region: Rect2) -> TextureRect:
	var atlas: AtlasTexture = AtlasTexture.new()
	atlas.atlas = BOX_TEXTURE
	atlas.region = region
	var rect: TextureRect = TextureRect.new()
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rect.texture = atlas
	rect.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	rect.stretch_mode = TextureRect.STRETCH_SCALE
	return rect

func _build_box() -> void:
	var tex_w: float = BOX_TEXTURE.get_size().x
	_frame_top = _make_slice_rect(Rect2(0.0, 0.0, tex_w, float(_SLICE_TOP_PX)))
	_frame_mid = _make_slice_rect(Rect2(0.0, float(_SLICE_TOP_PX), tex_w, float(_SLICE_MID_PX)))
	_frame_bot = _make_slice_rect(Rect2(0.0, float(_SLICE_BOT_Y), tex_w, float(_SLICE_BOT_PX)))
	add_child(_frame_top)
	add_child(_frame_mid)
	add_child(_frame_bot)

	_speaker_label = Label.new()
	_speaker_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_speaker_label.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_DISABLED
	_speaker_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_speaker_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_speaker_label.add_theme_font_size_override("font_size", SPEAKER_FONT_SIZE)
	_speaker_label.add_theme_color_override("font_color", _SPEAKER_COLOR)
	_speaker_label.add_theme_color_override("font_outline_color", _OUTLINE_COLOR)
	_speaker_label.add_theme_color_override("font_shadow_color", _SHADOW_COLOR)
	_speaker_label.add_theme_constant_override("outline_size", 2)
	_speaker_label.add_theme_constant_override("shadow_offset_x", 1)
	_speaker_label.add_theme_constant_override("shadow_offset_y", 1)
	_speaker_label.add_theme_constant_override("shadow_outline_size", 1)
	_speaker_label.text = speaker_name
	add_child(_speaker_label)

	_label = Label.new()
	_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_label.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_ALWAYS
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_label.add_theme_font_size_override("font_size", TEXT_FONT_SIZE)
	_label.add_theme_color_override("font_color", _TEXT_COLOR)
	_label.add_theme_color_override("font_outline_color", _OUTLINE_COLOR)
	_label.add_theme_color_override("font_shadow_color", _SHADOW_COLOR)
	_label.add_theme_constant_override("outline_size", 2)
	_label.add_theme_constant_override("shadow_offset_x", 1)
	_label.add_theme_constant_override("shadow_offset_y", 1)
	_label.add_theme_constant_override("shadow_outline_size", 1)
	_label.add_theme_constant_override("line_spacing", TEXT_LINE_SPACING)
	add_child(_label)

func _layout_regions(width: float, height: float) -> void:
	var tex_size: Vector2 = BOX_TEXTURE.get_size()
	var base_h: float = float(_base_height) if _base_height > 1 else maxf(1.0, round(width * tex_size.y / tex_size.x))
	var top_h: float = round(width * float(_SLICE_TOP_PX) / tex_size.x)
	var bot_h: float = round(width * float(_SLICE_BOT_PX) / tex_size.x)
	if height >= top_h + bot_h:
		_frame_top.position = Vector2.ZERO
		_frame_top.size = Vector2(width, top_h)
		_frame_mid.visible = true
		_frame_mid.position = Vector2(0.0, top_h)
		_frame_mid.size = Vector2(width, height - top_h - bot_h)
		_frame_bot.position = Vector2(0.0, height - bot_h)
		_frame_bot.size = Vector2(width, bot_h)
	else:
		_frame_mid.visible = false
		var split_top: float = floor(height * top_h / maxf(1.0, top_h + bot_h))
		_frame_top.position = Vector2.ZERO
		_frame_top.size = Vector2(width, split_top)
		_frame_bot.position = Vector2(0.0, split_top)
		_frame_bot.size = Vector2(width, maxf(1.0, height - split_top))

	var name_left: float = round(width * _NAME_LEFT)
	var name_top: float = round(base_h * _NAME_TOP)
	var name_right: float = round(width * _NAME_RIGHT)
	var name_bottom: float = round(base_h * _NAME_BOTTOM)
	_speaker_label.position = Vector2(name_left, name_top)
	_speaker_label.size = Vector2(maxf(name_right - name_left, 1.0), maxf(name_bottom - name_top, 1.0))

	var body_left: float = round(width * _BODY_LEFT)
	var body_top: float = round(base_h * _BODY_TOP)
	var body_right: float = round(width * _BODY_RIGHT)
	var body_bottom: float = height - round(base_h * _BODY_BOTTOM_PAD)
	_label.position = Vector2(body_left, body_top)
	_label.size = Vector2(maxf(body_right - body_left, 1.0), maxf(body_bottom - body_top, 1.0))

func _fit_speaker_font_size() -> void:
	if speaker_name.is_empty():
		return
	var max_w: float = _speaker_label.size.x
	var chosen: int = SPEAKER_FONT_SIZE
	for candidate: int in range(SPEAKER_FONT_SIZE, MIN_SPEAKER_FONT_SIZE - 1, -1):
		_speaker_label.add_theme_font_size_override("font_size", candidate)
		_speaker_label.text = speaker_name
		if _speaker_label.get_minimum_size().x <= max_w:
			chosen = candidate
			break
		chosen = candidate
	_speaker_label.add_theme_font_size_override("font_size", chosen)

func _fit_line_font_size(key: StringName) -> void:
	var max_height: float = _label.size.y
	var box_width: float = _label.size.x
	if max_height <= 1.0 or box_width <= 1.0:
		return
	var chosen: int = TEXT_FONT_SIZE
	var saved_autowrap: TextServer.AutowrapMode = _label.autowrap_mode
	_label.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_DISABLED
	_label.custom_minimum_size = Vector2(box_width, 0.0)
	var resolved: String = tr(key)
	for candidate: int in range(TEXT_FONT_SIZE, MIN_TEXT_FONT_SIZE - 1, -1):
		_label.add_theme_font_size_override("font_size", candidate)
		_label.text = resolved
		if _label.get_minimum_size().y <= max_height:
			chosen = candidate
			break
		chosen = candidate
	_label.custom_minimum_size = Vector2.ZERO
	_label.autowrap_mode = saved_autowrap
	_label.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_ALWAYS
	_text_font_size = chosen
	_label.add_theme_font_size_override("font_size", _text_font_size)

func _apply_open_step(step: int) -> void:
	var full_width: float = _final_right - _final_left
	var full_height: float = _final_bottom - _final_top
	var width: float = full_width
	var height: float = full_height
	if step < OPEN_STEP_COUNT:
		var ratio: float = float(step + 1) / float(OPEN_STEP_COUNT + 1)
		height = maxf(12.0, floor(full_height * ratio))
	var center_y: float = floor((_final_top + _final_bottom) * 0.5)
	custom_minimum_size = Vector2(width, height)
	size = Vector2(width, height)
	offset_left = _final_left
	offset_right = _final_left + width
	offset_top = center_y - floor(height * 0.5)
	offset_bottom = offset_top + height
	_layout_regions(width, height)

func _show_current_line() -> void:
	_speaker_label.text = speaker_name
	var current_key: StringName = line_keys[_line_index]
	_fit_line_font_size(current_key)
	_label.text = String(current_key)
