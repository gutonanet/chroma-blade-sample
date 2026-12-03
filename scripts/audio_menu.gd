class_name AudioMenu
extends Control

const MENU_ICON: Texture2D = preload("res://images/hud/menu_icon.png")
const MUSIC_ON_ICON: Texture2D = preload("res://images/hud/music_on.png")
const MUSIC_OFF_ICON: Texture2D = preload("res://images/hud/music_off.png")
const SFX_ON_ICON: Texture2D = preload("res://images/hud/sfx_on.png")
const SFX_OFF_ICON: Texture2D = preload("res://images/hud/sfx_off.png")

const BUTTON_SIZE: int = 32
const ICON_SIZE: int = 32
const SLOT_SIZE: int = 36
const PANEL_PADDING: int = 6
const SLOT_GAP: int = 6
const PANEL_WIDTH: int = PANEL_PADDING * 2 + SLOT_SIZE * 2 + SLOT_GAP
const PANEL_HEIGHT: int = PANEL_PADDING * 2 + SLOT_SIZE
const MARGIN_ABOVE_BAR: int = 4
const PANEL_GAP: int = 4
const BUTTON_HIT_MARGIN: float = 4.0
const SLOT_HIT_MARGIN: float = 3.0
const TOUCH_MOUSE_DEDUP_MSEC: int = 60

const COLOR_OUTLINE: Color = Color(0.101961, 0.0509804, 0.109804, 1.0)
const COLOR_GOLD_DARK: Color = Color(0.831373, 0.501961, 0.141176, 1.0)
const COLOR_GOLD_LIGHT: Color = Color(0.94902, 0.713726, 0.239216, 1.0)
const COLOR_STONE: Color = Color(0.4, 0.341176, 0.309804, 1.0)
const COLOR_STONE_INNER: Color = Color(0.513726, 0.45098, 0.411765, 1.0)
const COLOR_SLOT_BG: Color = Color(0.286275, 0.243137, 0.223529, 1.0)
const COLOR_SLOT_ON: Color = Color(0.94902, 0.713726, 0.239216, 1.0)
const COLOR_SLOT_OFF: Color = Color(0.556863, 0.254902, 0.278431, 1.0)

var _button: TextureRect
var _panel: Control
var _music_slot: Control
var _music_rim: ColorRect
var _music_icon: TextureRect
var _sfx_slot: Control
var _sfx_rim: ColorRect
var _sfx_icon: TextureRect
var _last_touch_msec: int = -1000

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_build_button()
	_build_panel()
	if not Music.settings_changed.is_connected(_refresh_icons):
		Music.settings_changed.connect(_refresh_icons)
	_refresh_icons()

func place_above_bar(right_edge: int, bar_top: int) -> void:
	var button_x: int = right_edge - BUTTON_SIZE
	var button_y: int = bar_top - BUTTON_SIZE - MARGIN_ABOVE_BAR
	if _button != null:
		_button.position = Vector2(float(button_x), float(button_y))
		_button.size = Vector2(float(BUTTON_SIZE), float(BUTTON_SIZE))
	if _panel != null:
		var panel_x: int = right_edge - PANEL_WIDTH
		var panel_y: int = button_y - PANEL_HEIGHT - PANEL_GAP
		_panel.position = Vector2(float(panel_x), float(panel_y))
		_panel.size = Vector2(float(PANEL_WIDTH), float(PANEL_HEIGHT))

func is_open() -> bool:
	return _panel != null and _panel.visible

func close_menu() -> void:
	if _panel != null:
		_panel.visible = false

func toggle_menu() -> void:
	if _panel == null:
		return
	_panel.visible = not _panel.visible
	if _panel.visible:
		_refresh_icons()

func handle_input(event: InputEvent) -> bool:
	if not visible:
		return false
	var phase: int = _pointer_phase(event)
	if phase == 0:
		return false
	var pos: Vector2 = _pointer_position(event)
	var pressed: bool = phase > 0
	if _button != null and _hit_rect(_button, BUTTON_HIT_MARGIN).has_point(pos):
		get_viewport().set_input_as_handled()
		if pressed:
			toggle_menu()
		return true
	if not is_open():
		return false
	if _music_slot != null and _hit_rect(_music_slot, SLOT_HIT_MARGIN).has_point(pos):
		get_viewport().set_input_as_handled()
		if pressed:
			Music.toggle_music()
		return true
	if _sfx_slot != null and _hit_rect(_sfx_slot, SLOT_HIT_MARGIN).has_point(pos):
		get_viewport().set_input_as_handled()
		if pressed:
			Music.toggle_sfx()
		return true
	if _panel != null and _panel.get_global_rect().has_point(pos):
		get_viewport().set_input_as_handled()
		return true
	if pressed:
		close_menu()
		get_viewport().set_input_as_handled()
		return true
	return false

func _hit_rect(control: Control, margin: float) -> Rect2:
	return control.get_global_rect().grow(margin)

func _build_button() -> void:
	var button: TextureRect = TextureRect.new()
	button.texture = MENU_ICON
	button.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	button.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	button.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	button.mouse_filter = Control.MOUSE_FILTER_IGNORE
	button.size = Vector2(float(BUTTON_SIZE), float(BUTTON_SIZE))
	add_child(button)
	_button = button

func _build_panel() -> void:
	var panel: Control = Control.new()
	panel.visible = false
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.size = Vector2(float(PANEL_WIDTH), float(PANEL_HEIGHT))
	add_child(panel)
	_panel = panel

	_add_rect(panel, Rect2i(0, 0, PANEL_WIDTH, PANEL_HEIGHT), COLOR_OUTLINE)
	_add_rect(panel, Rect2i(1, 1, PANEL_WIDTH - 2, PANEL_HEIGHT - 2), COLOR_GOLD_DARK)
	_add_rect(panel, Rect2i(2, 2, PANEL_WIDTH - 4, PANEL_HEIGHT - 4), COLOR_GOLD_LIGHT)
	_add_rect(panel, Rect2i(3, 3, PANEL_WIDTH - 6, PANEL_HEIGHT - 6), COLOR_STONE)
	_add_rect(panel, Rect2i(4, 4, PANEL_WIDTH - 8, PANEL_HEIGHT - 8), COLOR_STONE_INNER)

	var left_x: int = PANEL_PADDING
	var right_x: int = PANEL_PADDING + SLOT_SIZE + SLOT_GAP
	var slot_y: int = PANEL_PADDING
	var music_parts: Array = _make_slot(panel, Vector2i(left_x, slot_y), MUSIC_ON_ICON)
	_music_slot = music_parts[0] as Control
	_music_rim = music_parts[1] as ColorRect
	_music_icon = music_parts[2] as TextureRect

	var sfx_parts: Array = _make_slot(panel, Vector2i(right_x, slot_y), SFX_ON_ICON)
	_sfx_slot = sfx_parts[0] as Control
	_sfx_rim = sfx_parts[1] as ColorRect
	_sfx_icon = sfx_parts[2] as TextureRect

func _make_slot(parent: Control, pos: Vector2i, texture: Texture2D) -> Array:
	var slot: Control = Control.new()
	slot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	slot.position = Vector2(float(pos.x), float(pos.y))
	slot.size = Vector2(float(SLOT_SIZE), float(SLOT_SIZE))
	parent.add_child(slot)

	_add_rect(slot, Rect2i(0, 0, SLOT_SIZE, SLOT_SIZE), COLOR_OUTLINE)
	var rim: ColorRect = _add_rect(slot, Rect2i(1, 1, SLOT_SIZE - 2, SLOT_SIZE - 2), COLOR_SLOT_ON)
	_add_rect(slot, Rect2i(2, 2, SLOT_SIZE - 4, SLOT_SIZE - 4), COLOR_SLOT_BG)

	var icon: TextureRect = TextureRect.new()
	icon.texture = texture
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var offset: int = int((SLOT_SIZE - ICON_SIZE) / 2.0)
	icon.position = Vector2(float(offset), float(offset))
	icon.size = Vector2(float(ICON_SIZE), float(ICON_SIZE))
	slot.add_child(icon)
	return [slot, rim, icon]

func _add_rect(parent: Control, bounds: Rect2i, color: Color) -> ColorRect:
	var rect: ColorRect = ColorRect.new()
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rect.position = Vector2(float(bounds.position.x), float(bounds.position.y))
	rect.size = Vector2(float(bounds.size.x), float(bounds.size.y))
	rect.color = color
	parent.add_child(rect)
	return rect

func _refresh_icons() -> void:
	if _music_icon != null:
		_music_icon.texture = MUSIC_ON_ICON if Music.music_enabled else MUSIC_OFF_ICON
	if _music_rim != null:
		_music_rim.color = COLOR_SLOT_ON if Music.music_enabled else COLOR_SLOT_OFF
	if _sfx_icon != null:
		_sfx_icon.texture = SFX_ON_ICON if Music.sfx_enabled else SFX_OFF_ICON
	if _sfx_rim != null:
		_sfx_rim.color = COLOR_SLOT_ON if Music.sfx_enabled else COLOR_SLOT_OFF

func _pointer_phase(event: InputEvent) -> int:
	if event is InputEventScreenTouch:
		_last_touch_msec = Time.get_ticks_msec()
		var touch: InputEventScreenTouch = event as InputEventScreenTouch
		return 1 if touch.pressed else -1
	if event is InputEventMouseButton:
		var mouse: InputEventMouseButton = event as InputEventMouseButton
		if mouse.button_index != MOUSE_BUTTON_LEFT:
			return 0
		if mouse.device == InputEvent.DEVICE_ID_EMULATION:
			var emu_pos: Vector2 = mouse.global_position
			if is_open() or (_button != null and _hit_rect(_button, BUTTON_HIT_MARGIN).has_point(emu_pos)):
				get_viewport().set_input_as_handled()
			return 0
		if Time.get_ticks_msec() - _last_touch_msec <= TOUCH_MOUSE_DEDUP_MSEC:
			return 0
		return 1 if mouse.pressed else -1
	return 0

func _pointer_position(event: InputEvent) -> Vector2:
	if event is InputEventScreenTouch:
		return (event as InputEventScreenTouch).position
	if event is InputEventMouseButton:
		return (event as InputEventMouseButton).global_position
	return Vector2.ZERO
