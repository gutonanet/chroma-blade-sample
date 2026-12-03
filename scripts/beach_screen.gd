extends Control

const BOARD_SCENE: PackedScene = preload("res://scenes/board_view.tscn")
const BEACH_TEXTURE: Texture2D = preload("res://images/scene_beach.jpeg")
const SEMIHUMAN_TEXTURE: Texture2D = preload("res://images/characters/semihuman_talk.png")
const SEMIHUMAN_FIRE_ATTACK: Texture2D = preload("res://images/characters/semihuman_fire_attack.png")
const SEMIHUMAN_FIRE_ATTACK_1: Texture2D = preload("res://images/characters/semihuman_fire_attack_1.png")
const SEMIHUMAN_FIRE_ATTACK_2: Texture2D = preload("res://images/characters/semihuman_fire_attack_2.png")
const SEMIHUMAN_FIRE_ATTACK_3: Texture2D = preload("res://images/characters/semihuman_fire_attack_3.png")
const SPIRIT_TEXTURE: Texture2D = preload("res://images/characters/spirit_waiting_1.png")
const LEVEL_LIVES_TEXTURE: Texture2D = preload("res://images/hud/level_lifes.png")
const SELECT_TEXTURE: Texture2D = preload("res://images/hud/select_person_element.png")
const ALANA_FACE_TEXTURE: Texture2D = preload("res://images/hud/alana_face.png")
const FIRE_GEM_TEXTURE: Texture2D = preload("res://images/hud/fire_gem.png")
const ALANA_VICTORY: Texture2D = preload("res://images/victory/alana.png")
const ALANA_DEFEAT: Texture2D = preload("res://images/defeat/alana.png")
const DEFEAT_TROPHY: Texture2D = preload("res://images/defeat/trophy.png")
const DEFEAT_STARS: Array[Texture2D] = [
	preload("res://images/defeat/star_2.png"),
	preload("res://images/defeat/star_3.png"),
	preload("res://images/defeat/star_0.png"),
	preload("res://images/defeat/star_1.png"),
]
const ATTACK_SOUND: AudioStream = preload("res://audio/attack.wav")
const SLIME_GRUMBLE: AudioStream = preload("res://audio/slime_grumble.wav")
const SLIME_LAUGH: AudioStream = preload("res://audio/slime_laugh.wav")
const VICTORY_JINGLE: AudioStream = preload("res://audio/victory.wav")
const DEFEAT_JINGLE: AudioStream = preload("res://audio/defeat.wav")

const START_SCENE_PATH: String = "res://scenes/start_screen.tscn"
const ATTACK_FPS: float = 8.0
const LAUGH_GAP_MSEC: int = 1600
const DEFEAT_LOCK_MSEC: int = 1500
const VICTORY_HEIGHT: int = 115
const HUD_MARGIN: int = 4
const LEVEL_CENTER: Vector2 = Vector2(0.243, 0.42)
const SWORD_COUNT_POS: Vector2 = Vector2(0.615, 0.48)
const LIVES_POS: Vector2 = Vector2(0.83, 0.48)
const LARA_SLOT: Vector2 = Vector2(0.1165, 0.498)
const FIRE_GEM_SLOT: Vector2 = Vector2(0.1982, 0.498)
const ALANA_FACE_HEIGHT: float = 260.0
const FIRE_CHOICE: Rect2 = Rect2(1555, 176, 244, 228)
const GEM_ICON_SCALE: float = 1.2
const SLOT_GEM_HEIGHT: float = 200.0
const SLOT_GEM_MAX_WIDTH: float = 190.0
const SIDE_MARGIN: int = 6
const ISOLATION_GAP: int = 4
const CHARACTER_HEIGHT: int = 92
const SPIRIT_HEIGHT: int = 118
const BEACH_BOARD_LEFT: int = 145
const BEACH_BOARD_TOP: int = 204
const BEACH_CELL_X: int = 36
const BEACH_CELL_Y: int = 39
const BEACH_SLIME_SIZE: int = 43
const SLIME_CELL_SCALE: float = 1.0
const SLIME_VISUAL_BOOST: float = 1.1
const SLIME_ROW_STRETCH: float = 1.28
const BASE_VIEWPORT_WIDTH: float = 360.0
const BASE_VIEWPORT_HEIGHT: float = 640.0
const ALANA_FOOT_Y: int = 376
const SPIRIT_FOOT_Y: int = 376

const _SPEAKER_NONE: int = 0
const _SPEAKER_SPIRIT: int = 1
const _SPEAKER_ELF: int = 2
const _SPEAKER_SEMIHUMAN: int = 3
const _SPEAKER_SPIRIT_RETURN: int = 4

const _SPIRIT_LINES: Array[StringName] = [
	&"dialogue.spirit.1",
	&"dialogue.spirit.2",
	&"dialogue.spirit.3",
	&"dialogue.spirit.4",
	&"dialogue.spirit.5",
]
const _ELF_LINES: Array[StringName] = [
	&"dialogue.elf.1",
	&"dialogue.elf.2",
	&"dialogue.elf.3",
	&"dialogue.elf.4",
	&"dialogue.elf.5",
]
const _SEMIHUMAN_LINES: Array[StringName] = [
	&"dialogue.semihuman.1",
	&"dialogue.semihuman.2",
]
const _SPIRIT_RETURN_LINES: Array[StringName] = [
	&"dialogue.spirit.6",
	&"dialogue.spirit.7",
	&"dialogue.spirit.8",
	&"dialogue.spirit.9",
	&"dialogue.spirit.10",
	&"dialogue.spirit.11",
	&"dialogue.spirit.12",
	&"dialogue.spirit.13",
	&"dialogue.spirit.14",
	&"dialogue.spirit.15",
	&"dialogue.spirit.16",
	&"dialogue.spirit.17",
	&"dialogue.spirit.18",
]

const HAND_PIXELS: PackedStringArray = [
	"....OO..........",
	"...OYYO.........",
	"...OYYO.........",
	"...OYYO.........",
	"...OYYOOO.......",
	"...OYYOYYOOO....",
	".OOOYYOYYOYYOO..",
	"OYYOYYOYYOYYOYO.",
	"OYYOYYCYYCYYCYO.",
	".OYCYYYYYYYYYYO.",
	".OYCYYYYYYYYYYO.",
	"..OYYYYYYYYYYO..",
	"..OYYYYYYYYYYO..",
	"...OYYYYYYYYO...",
	"...OCCCCCYYO....",
	"....OOOOOOO.....",
]

@onready var _characters: Control = $Characters

var _dialogue: SpiritDialogue
var _speaker: int = _SPEAKER_NONE
var _accepting_tap: bool = false
var _semihuman_sprite: TextureRect
var _spirit: ElaineSprite
var _semihuman_x: int = 0
var _semihuman_bottom: int = 0
var _semihuman_size: Vector2i = Vector2i.ZERO
var _spirit_x: int = 0
var _spirit_bottom: int = 0
var _board: BoardView
var _level_bar: TextureRect
var _level_bar_size: Vector2 = Vector2.ZERO
var _level_label: Label
var _attacks_label: Label
var _lives_label: Label
var _select_bar: TextureRect
var _select_bar_size: Vector2 = Vector2.ZERO
var _selected_face: TextureRect
var _selected_gem: TextureRect
var _fire_gem_icon: TextureRect
var _alana_boot_span: float = 0.0
var _alana_foot_x: float = 0.0
var _column_width: int = 0
var _attack_timer: Timer
var _attack_frames: Array[Texture2D] = []
var _attack_index: int = 0
var _attacking: bool = false
var _attack_cell: Vector2i = Vector2i.ZERO
var _attack_sound: AudioStreamPlayer
var _slime_grumble: AudioStreamPlayer
var _slime_laugh: AudioStreamPlayer
var _victory_jingle: AudioStreamPlayer
var _defeat_jingle: AudioStreamPlayer
var _next_laugh_msec: int = 0
var _board_area: Vector2 = Vector2.ZERO
var _band_top: int = 0
var _band_bottom: int = 0
var _stage_hud_shown: bool = false
var _victory_shown: bool = false
var _victory_celebration: VictoryCelebration
var _defeat_shown: bool = false
var _defeat_celebration: VictoryCelebration
var _defeat_retry_banner: PanelContainer
var _defeat_unlock_msec: int = 0
var _audio_menu: AudioMenu
var _coach_layer: Control
var _coach_box: Panel
var _coach_hand: TextureRect
var _coach_pill: PanelContainer
var _coach_label: Label
var _coach_timer: Timer
var _coach_tick: int = 0
var _coach_base_hand_pos: Vector2 = Vector2.ZERO
var _hand_texture: Texture2D

func _ready() -> void:
	CombatRules.ensure()
	if not ProgressStore.progress_changed.is_connected(_refresh_counters):
		ProgressStore.progress_changed.connect(_refresh_counters)
	_attack_timer = Timer.new()
	_attack_timer.one_shot = false
	_attack_timer.wait_time = 1.0 / ATTACK_FPS
	_attack_timer.timeout.connect(_advance_attack)
	add_child(_attack_timer)
	_coach_timer = Timer.new()
	_coach_timer.one_shot = false
	_coach_timer.wait_time = 0.14
	_coach_timer.timeout.connect(_tick_level1_coach)
	add_child(_coach_timer)
	var sfx_bus: StringName = Music.sfx_bus()
	_attack_sound = AudioStreamPlayer.new()
	_attack_sound.bus = sfx_bus
	_attack_sound.stream = ATTACK_SOUND
	_attack_sound.volume_db = -6.0
	_attack_sound.finished.connect(_on_attack_sound_finished)
	add_child(_attack_sound)
	_slime_grumble = AudioStreamPlayer.new()
	_slime_grumble.bus = sfx_bus
	_slime_grumble.stream = SLIME_GRUMBLE
	_slime_grumble.volume_db = -6.0
	add_child(_slime_grumble)
	_slime_laugh = AudioStreamPlayer.new()
	_slime_laugh.bus = sfx_bus
	_slime_laugh.stream = SLIME_LAUGH
	_slime_laugh.volume_db = -8.0
	add_child(_slime_laugh)
	_victory_jingle = AudioStreamPlayer.new()
	_victory_jingle.bus = sfx_bus
	_victory_jingle.stream = VICTORY_JINGLE
	_victory_jingle.volume_db = -6.0
	add_child(_victory_jingle)
	_defeat_jingle = AudioStreamPlayer.new()
	_defeat_jingle.bus = sfx_bus
	_defeat_jingle.stream = DEFEAT_JINGLE
	_defeat_jingle.volume_db = -6.0
	add_child(_defeat_jingle)

	Music.play_for_level(ProgressStore.level)
	var scene: TextureRect = get_node_or_null("Scene") as TextureRect
	if scene != null:
		scene.texture = BEACH_TEXTURE
	var area_size: Vector2 = get_viewport_rect().size
	var semihuman_size: Vector2i = _pixel_size(SEMIHUMAN_TEXTURE, CHARACTER_HEIGHT)
	var spirit_size: Vector2i = ElaineSprite.size_for_height(SPIRIT_HEIGHT)
	_prepare_pose_layout()
	_semihuman_x = SIDE_MARGIN
	_semihuman_bottom = _foot_y(ALANA_FOOT_Y, area_size.y)
	_semihuman_size = semihuman_size
	_spirit_x = int(area_size.x) - SIDE_MARGIN - spirit_size.x
	_spirit_bottom = _foot_y(SPIRIT_FOOT_Y, area_size.y)
	_semihuman_sprite = _add_sprite(SEMIHUMAN_TEXTURE, _semihuman_x, _semihuman_bottom, semihuman_size)
	if not ProgressStore.needs_opening_intro():
		_show_stage_hud()
		return
	_ensure_spirit()
	_speaker = _SPEAKER_SPIRIT
	_place_dialogue(_SPIRIT_LINES, "Elaine")

func _process(_delta: float) -> void:
	_accepting_tap = true

func _input(event: InputEvent) -> void:
	if _dialogue == null:
		if _victory_shown and _is_screen_press(event):
			get_viewport().set_input_as_handled()
			_continue_after_victory()
			return
		if _defeat_shown:
			if _is_screen_press(event):
				get_viewport().set_input_as_handled()
				if Time.get_ticks_msec() >= _defeat_unlock_msec:
					_retry_after_defeat()
			return
		if _audio_menu != null and _audio_menu.handle_input(event):
			return
		_input_attack(event)
		return
	if not _accepting_tap or not _is_screen_press(event):
		return
	_accepting_tap = false
	get_viewport().set_input_as_handled()
	if _dialogue.is_opening():
		return
	if not _dialogue.is_on_last_line():
		_dialogue.advance()
		return
	if _speaker == _SPEAKER_SPIRIT:
		_close_dialogue()
		_speaker = _SPEAKER_ELF
		_place_dialogue(_ELF_LINES, "Lara")
		return
	if _speaker == _SPEAKER_ELF:
		_close_dialogue()
		_speaker = _SPEAKER_SEMIHUMAN
		_place_dialogue(_SEMIHUMAN_LINES, "Alana")
		return
	if _speaker == _SPEAKER_SEMIHUMAN:
		_close_dialogue()
		_speaker = _SPEAKER_SPIRIT_RETURN
		_place_dialogue(_SPIRIT_RETURN_LINES, "Elaine")
		return
	if _speaker == _SPEAKER_SPIRIT_RETURN:
		_close_dialogue()
		_speaker = _SPEAKER_NONE
		ProgressStore.mark_opening_intro_seen()
		_show_stage_hud()

func _is_screen_press(event: InputEvent) -> bool:
	if event is InputEventScreenTouch:
		return (event as InputEventScreenTouch).pressed
	if event is InputEventMouseButton:
		var mouse_event: InputEventMouseButton = event as InputEventMouseButton
		if mouse_event.device == InputEvent.DEVICE_ID_EMULATION:
			return false
		return mouse_event.pressed and mouse_event.button_index == MOUSE_BUTTON_LEFT
	return false

func _pointer_position(event: InputEvent) -> Vector2:
	if event is InputEventScreenTouch:
		return (event as InputEventScreenTouch).position
	if event is InputEventMouseButton:
		return (event as InputEventMouseButton).global_position
	return Vector2.ZERO

func _place_dialogue(lines: Array[StringName], speaker_label: String) -> void:
	var area: Vector2 = get_viewport_rect().size
	var left: int = HUD_MARGIN
	var width: int = maxi(1, int(area.x) - HUD_MARGIN * 2)
	_dialogue = SpiritDialogue.new()
	_dialogue.line_keys = lines
	_dialogue.speaker_name = speaker_label
	add_child(_dialogue)
	var height: int = _dialogue.configure(width)
	var top: int = maxi(HUD_MARGIN, int(area.y) - HUD_MARGIN - height)
	_dialogue.anchor_left = 0.0
	_dialogue.anchor_top = 0.0
	_dialogue.anchor_right = 0.0
	_dialogue.anchor_bottom = 0.0
	_dialogue.offset_left = float(left)
	_dialogue.offset_top = float(top)
	_dialogue.offset_right = float(left + width)
	_dialogue.offset_bottom = float(top + height)
	_dialogue.play_open()

func _close_dialogue() -> void:
	if _dialogue == null:
		return
	var previous: SpiritDialogue = _dialogue
	_dialogue = null
	remove_child(previous)
	previous.queue_free()

func _ensure_spirit() -> void:
	if _spirit != null:
		return
	var spirit_size: Vector2i = ElaineSprite.size_for_height(SPIRIT_HEIGHT)
	var spirit: ElaineSprite = ElaineSprite.new()
	spirit.setup(spirit_size, true)
	spirit.position = Vector2(float(_spirit_x), float(_spirit_bottom - spirit_size.y))
	_characters.add_child(spirit)
	_spirit = spirit

func _remove_spirit() -> void:
	if _spirit == null:
		return
	var spirit: ElaineSprite = _spirit
	_spirit = null
	spirit.queue_free()

func _show_stage_hud() -> void:
	if _stage_hud_shown:
		return
	_stage_hud_shown = true
	_remove_spirit()
	_apply_combat_pose()
	var area: Vector2 = get_viewport_rect().size
	var width: int = int(area.x) - HUD_MARGIN * 2
	var level_height: int = _bar_height(LEVEL_LIVES_TEXTURE, width)
	var level_bar: TextureRect = _add_hud_bar(LEVEL_LIVES_TEXTURE, HUD_MARGIN, HUD_MARGIN, width, level_height)
	_level_bar = level_bar
	_level_bar_size = Vector2(float(width), float(level_height))
	_level_label = _make_hud_value(level_bar, str(ProgressStore.level), false)
	_attacks_label = _make_hud_value(level_bar, "x %d" % ProgressStore.attacks, true)
	_lives_label = _make_hud_value(level_bar, "x %d" % ProgressStore.lives, true)
	_place_hud_value(_level_label, LEVEL_CENTER, false, 20)
	_place_hud_value(_attacks_label, SWORD_COUNT_POS, true, 14)
	_place_hud_value(_lives_label, LIVES_POS, true, 14)

	var select_height: int = _bar_height(SELECT_TEXTURE, width)
	var select_y: int = int(area.y) - HUD_MARGIN - select_height
	var select_bar: TextureRect = _add_hud_bar(SELECT_TEXTURE, HUD_MARGIN, select_y, width, select_height)
	_select_bar = select_bar
	var select_size: Vector2 = Vector2(float(width), float(select_height))
	_select_bar_size = select_size
	_selected_face = _add_hud_icon(select_bar, ALANA_FACE_TEXTURE, LARA_SLOT, select_size)
	_selected_gem = _add_hud_icon(select_bar, FIRE_GEM_TEXTURE, FIRE_GEM_SLOT, select_size)
	_fire_gem_icon = _add_gem_icon(select_bar, FIRE_GEM_TEXTURE, FIRE_CHOICE, select_size)

	var audio_menu: AudioMenu = AudioMenu.new()
	audio_menu.z_index = 12
	add_child(audio_menu)
	audio_menu.place_above_bar(int(area.x) - HUD_MARGIN, select_y)
	_audio_menu = audio_menu

	var band_top: int = HUD_MARGIN + level_height + HUD_MARGIN
	var band_bottom: int = select_y - HUD_MARGIN
	_board_area = area
	_band_top = band_top
	_band_bottom = band_bottom
	_show_board(area, band_top, band_bottom)

func _show_board(area_size: Vector2, band_top: int, band_bottom: int) -> void:
	var config: LevelConfig = LevelConfig.load_by_id(ProgressStore.level)
	if config == null:
		return
	var columns: int = maxi(1, config.columns)
	var rows: int = maxi(1, config.rows)
	var metrics: Vector3i = _board_metrics(area_size)
	var board: BoardView = BOARD_SCENE.instantiate() as BoardView
	_board = board
	board.cell_size = metrics.x
	board.cell_height = metrics.y
	board.slime_scale_size = metrics.z
	var board_width: int = columns * metrics.x
	var board_height: int = rows * metrics.y
	board.position = Vector2(_board_origin(area_size, band_top, band_bottom, board_width, board_height))
	add_child(board)
	move_child(board, _characters.get_index())
	board.slime_wiggled.connect(_on_slime_wiggled)
	board.start_level(config)
	_refresh_level1_coach()

func _replace_board() -> void:
	if _board != null:
		var previous: BoardView = _board
		_board = null
		remove_child(previous)
		previous.queue_free()
	_show_board(_board_area, _band_top, _band_bottom)

func _board_metrics(area_size: Vector2) -> Vector3i:
	var scale_x: float = area_size.x / BASE_VIEWPORT_WIDTH
	var scale_y: float = area_size.y / BASE_VIEWPORT_HEIGHT
	var beach_cell_x: int = maxi(1, int(round(float(BEACH_CELL_X) * scale_x)))
	var beach_cell_y: int = maxi(1, int(round(float(BEACH_CELL_Y) * scale_y)))
	var beach_slime: int = maxi(1, int(round(float(BEACH_SLIME_SIZE) * scale_x)))
	return Vector3i(beach_cell_x, beach_cell_y, beach_slime)

func _board_origin(area_size: Vector2, band_top: int, band_bottom: int, board_width: int, board_height: int) -> Vector2i:
	var min_left: int = SIDE_MARGIN + _column_width + ISOLATION_GAP
	var max_left: int = maxi(min_left, int(area_size.x) - HUD_MARGIN - board_width)
	var board_x: int = clampi(int(round(float(BEACH_BOARD_LEFT) * area_size.x / BASE_VIEWPORT_WIDTH)), min_left, max_left)
	var max_top: int = maxi(band_top, band_bottom - board_height)
	var board_y: int = clampi(int(round(float(BEACH_BOARD_TOP) * area_size.y / BASE_VIEWPORT_HEIGHT)), band_top, max_top)
	return Vector2i(board_x, board_y)

func _input_attack(event: InputEvent) -> void:
	if _board == null or _attacking or _victory_shown or _defeat_shown or ProgressStore.lives <= 0 or ProgressStore.attacks <= 0 or not _is_screen_press(event):
		return
	var cell: Vector2i = _board.cell_at_global(_pointer_position(event))
	if not _board.has_slime_at(cell):
		return
	get_viewport().set_input_as_handled()
	_begin_attack(cell)

func _begin_attack(cell: Vector2i) -> void:
	_attack_frames = [
		SEMIHUMAN_FIRE_ATTACK,
		SEMIHUMAN_FIRE_ATTACK_1,
		SEMIHUMAN_FIRE_ATTACK_2,
		SEMIHUMAN_FIRE_ATTACK_3,
	]
	_attack_index = 0
	_attacking = true
	_attack_cell = cell
	_hide_level1_coach()
	ProgressStore.spend_attack()
	_refresh_counters()
	_play_strike_sound()
	_show_attack_frame()
	_board.show_attack_numbers(cell, ElementKind.from_name(ProgressStore.element_id))
	_board.play_hit(cell)
	_attack_timer.start()

func _advance_attack() -> void:
	_attack_index += 1
	if _attack_index >= _attack_frames.size():
		_attack_timer.stop()
		_attacking = false
		_attack_frames.clear()
		_resolve_attack()
		_apply_combat_pose()
		return
	_show_attack_frame()

func _show_attack_frame() -> void:
	if _semihuman_sprite == null or _attack_index >= _attack_frames.size():
		return
	_place_character(_semihuman_sprite, _attack_frames[_attack_index], _semihuman_bottom)

func _resolve_attack() -> void:
	if _board == null or _board.grid == null:
		return
	_board.grid.resolve_attack(_attack_cell.x, _attack_cell.y, ElementKind.from_name(ProgressStore.element_id))
	if _board.grid.is_cleared():
		_hide_level1_coach()
		_show_victory()
		return
	if ProgressStore.attacks <= 0:
		ProgressStore.spend_life()
		if not ProgressStore.out_of_lives:
			ProgressStore.attacks = ProgressStore.attack_allowance
			_refresh_counters()
	if ProgressStore.out_of_lives:
		_hide_level1_coach()
		_show_defeat()
		return
	_refresh_level1_coach()

func _play_strike_sound() -> void:
	if _slime_grumble.playing:
		_slime_grumble.stop()
	if _slime_laugh.playing:
		_slime_laugh.stop()
	_attack_sound.play()

func _on_attack_sound_finished() -> void:
	if _slime_grumble == null or _attack_sound.playing or _victory_shown or _defeat_shown:
		return
	if _victory_jingle.playing or _defeat_jingle.playing:
		return
	if _slime_laugh.playing:
		_slime_laugh.stop()
	_slime_grumble.play()

func _on_slime_wiggled() -> void:
	if _attacking or _victory_shown or _defeat_shown:
		return
	if _attack_sound.playing or _slime_grumble.playing or _slime_laugh.playing or _victory_jingle.playing or _defeat_jingle.playing:
		return
	var now_msec: int = Time.get_ticks_msec()
	if now_msec < _next_laugh_msec:
		return
	_slime_laugh.pitch_scale = randf_range(0.96, 1.06)
	_slime_laugh.play()
	_next_laugh_msec = now_msec + LAUGH_GAP_MSEC

func _show_victory() -> void:
	if _victory_shown:
		return
	_victory_shown = true
	if _defeat_jingle.playing:
		_defeat_jingle.stop()
	_victory_jingle.play()
	_place_victory_pose(_semihuman_sprite, ALANA_VICTORY, _semihuman_bottom)
	var celebration: VictoryCelebration = VictoryCelebration.new()
	_victory_celebration = celebration
	add_child(celebration)
	move_child(celebration, _characters.get_index())
	celebration.play(get_viewport_rect().size)

func _continue_after_victory() -> void:
	if not _victory_shown:
		return
	_victory_shown = false
	if _victory_jingle.playing:
		_victory_jingle.stop()
	if _victory_celebration != null:
		_victory_celebration.queue_free()
		_victory_celebration = null
	var change_error: Error = get_tree().change_scene_to_file(START_SCENE_PATH)
	if change_error != OK:
		push_error("Failed to return to start screen: %s" % error_string(change_error))

func _show_defeat() -> void:
	if _defeat_shown:
		return
	_defeat_shown = true
	_defeat_unlock_msec = Time.get_ticks_msec() + DEFEAT_LOCK_MSEC
	if _victory_jingle.playing:
		_victory_jingle.stop()
	_defeat_jingle.play()
	_place_victory_pose(_semihuman_sprite, ALANA_DEFEAT, _semihuman_bottom, CHARACTER_HEIGHT)
	_defeat_celebration = VictoryCelebration.new()
	_defeat_celebration.use_textures(DEFEAT_TROPHY, DEFEAT_STARS, 3)
	add_child(_defeat_celebration)
	move_child(_defeat_celebration, _characters.get_index())
	var area: Vector2 = get_viewport_rect().size
	_defeat_celebration.play(area)
	_show_defeat_retry_banner(area)

func _show_defeat_retry_banner(area: Vector2) -> void:
	if _defeat_retry_banner != null:
		_defeat_retry_banner.queue_free()
	var banner: PanelContainer = PanelContainer.new()
	banner.mouse_filter = Control.MOUSE_FILTER_IGNORE
	banner.z_index = 14
	var style: StyleBoxFlat = StyleBoxFlat.new()
	style.bg_color = Color(0.11, 0.13, 0.21, 0.94)
	style.border_color = Color(0.94902, 0.713726, 0.239216, 1.0)
	style.set_border_width_all(2)
	style.set_corner_radius_all(4)
	style.content_margin_left = 10.0
	style.content_margin_right = 10.0
	style.content_margin_top = 6.0
	style.content_margin_bottom = 6.0
	banner.add_theme_stylebox_override("panel", style)
	var lbl: Label = Label.new()
	lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lbl.text = tr(&"ui.tap_retry")
	lbl.custom_minimum_size = Vector2(minf(300.0, area.x - 24.0), 0.0)
	lbl.add_theme_font_size_override("font_size", 14)
	lbl.add_theme_color_override("font_color", Color(0.98, 0.92, 0.65, 1.0))
	banner.add_child(lbl)
	add_child(banner)
	banner.reset_size()
	var bsize: Vector2 = banner.get_combined_minimum_size()
	banner.position = Vector2(floor((area.x - bsize.x) * 0.5), floor(area.y * 0.68))
	_defeat_retry_banner = banner

func _retry_after_defeat() -> void:
	if not _defeat_shown:
		return
	_defeat_shown = false
	if _defeat_jingle.playing:
		_defeat_jingle.stop()
	if _defeat_celebration != null:
		_defeat_celebration.queue_free()
		_defeat_celebration = null
	if _defeat_retry_banner != null:
		_defeat_retry_banner.queue_free()
		_defeat_retry_banner = null
	ProgressStore.retry_current_level()
	_apply_combat_pose()
	_replace_board()
	_refresh_counters()

func _refresh_counters() -> void:
	if _level_label != null:
		_level_label.text = str(ProgressStore.level)
	if _attacks_label != null:
		_attacks_label.text = "x %d" % ProgressStore.attacks
	if _lives_label != null:
		_lives_label.text = "x %d" % ProgressStore.lives

func _prepare_pose_layout() -> void:
	_alana_boot_span = 367.0 * float(CHARACTER_HEIGHT) / 658.0
	var foot: Vector3 = _attack_foot(SEMIHUMAN_FIRE_ATTACK)
	var scale: float = _alana_boot_span / foot.z
	_alana_foot_x = float(SIDE_MARGIN) + foot.x * scale
	var right: float = _alana_foot_x + (SEMIHUMAN_FIRE_ATTACK.get_size().x - foot.x) * scale
	right = maxf(right, float(SIDE_MARGIN + _pixel_size(SEMIHUMAN_TEXTURE, CHARACTER_HEIGHT).x))
	_column_width = int(ceil(right - float(SIDE_MARGIN)))

func _attack_foot(texture: Texture2D) -> Vector3:
	if texture == SEMIHUMAN_FIRE_ATTACK:
		return Vector3(361.5, 657.0, 367.0)
	if texture == SEMIHUMAN_FIRE_ATTACK_1:
		return Vector3(334.5, 527.0, 367.0)
	if texture == SEMIHUMAN_FIRE_ATTACK_2:
		return Vector3(370.0, 613.0, 367.0)
	if texture == SEMIHUMAN_FIRE_ATTACK_3:
		return Vector3(357.0, 634.0, 367.0)
	return Vector3.ZERO

func _apply_combat_pose() -> void:
	if _victory_shown or _defeat_shown or _semihuman_sprite == null:
		return
	_place_character(_semihuman_sprite, SEMIHUMAN_FIRE_ATTACK, _semihuman_bottom)

func _place_victory_pose(sprite: TextureRect, texture: Texture2D, bottom: int, height: int = VICTORY_HEIGHT) -> void:
	if sprite == null or texture == null:
		return
	var pose_size: Vector2i = _pixel_size(texture, height)
	sprite.texture = texture
	sprite.offset_left = float(SIDE_MARGIN)
	sprite.offset_top = float(bottom - pose_size.y)
	sprite.offset_right = float(SIDE_MARGIN + pose_size.x)
	sprite.offset_bottom = float(bottom)

func _place_character(sprite: TextureRect, texture: Texture2D, bottom: int) -> void:
	sprite.texture = texture
	var foot: Vector3 = _attack_foot(texture)
	if foot == Vector3.ZERO:
		var talk_size: Vector2i = _pixel_size(texture, CHARACTER_HEIGHT)
		sprite.offset_left = float(SIDE_MARGIN)
		sprite.offset_top = float(bottom - talk_size.y)
		sprite.offset_right = float(SIDE_MARGIN + talk_size.x)
		sprite.offset_bottom = float(bottom)
		return
	var scale: float = _alana_boot_span / foot.z
	var source_size: Vector2 = texture.get_size()
	var left: int = int(round(_alana_foot_x - foot.x * scale))
	var top: int = int(round(float(bottom) - foot.y * scale))
	sprite.offset_left = float(left)
	sprite.offset_top = float(top)
	sprite.offset_right = float(left) + source_size.x * scale
	sprite.offset_bottom = float(top) + source_size.y * scale

func _pixel_size(texture: Texture2D, height: int) -> Vector2i:
	var source_size: Vector2 = texture.get_size()
	var width: int = maxi(1, int(round(source_size.x * float(height) / source_size.y)))
	return Vector2i(width, height)

func _foot_y(base_y: int, area_height: float) -> int:
	return int(round(float(base_y) * area_height / BASE_VIEWPORT_HEIGHT))

func _add_sprite(texture: Texture2D, x: int, bottom: int, size: Vector2i) -> TextureRect:
	var sprite: TextureRect = TextureRect.new()
	sprite.texture = texture
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	sprite.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sprite.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	sprite.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	sprite.anchor_left = 0.0
	sprite.anchor_top = 0.0
	sprite.anchor_right = 0.0
	sprite.anchor_bottom = 0.0
	sprite.offset_left = float(x)
	sprite.offset_top = float(bottom - size.y)
	sprite.offset_right = float(x + size.x)
	sprite.offset_bottom = float(bottom)
	_characters.add_child(sprite)
	return sprite

func _bar_height(texture: Texture2D, width: int) -> int:
	var source_size: Vector2 = texture.get_size()
	return maxi(1, int(round(source_size.y * float(width) / source_size.x)))

func _add_hud_bar(texture: Texture2D, x: int, y: int, width: int, height: int) -> TextureRect:
	var bar: TextureRect = TextureRect.new()
	bar.texture = texture
	bar.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bar.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bar.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	bar.anchor_left = 0.0
	bar.anchor_top = 0.0
	bar.anchor_right = 0.0
	bar.anchor_bottom = 0.0
	bar.offset_left = float(x)
	bar.offset_top = float(y)
	bar.offset_right = float(x + width)
	bar.offset_bottom = float(y + height)
	add_child(bar)
	return bar

func _make_hud_value(bar: TextureRect, value: String, align_left: bool) -> Label:
	var label: Label = Label.new()
	label.text = value
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT if align_left else HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_color_override("font_color", Color(0.941176, 0.956863, 1, 1))
	label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 1))
	label.add_theme_constant_override("outline_size", 1 if align_left else 2)
	bar.add_child(label)
	return label

func _place_hud_value(label: Label, anchor: Vector2, align_left: bool, font_size: int) -> void:
	if label == null:
		return
	label.add_theme_font_size_override("font_size", font_size)
	var box: Vector2 = Vector2(52.0, 22.0) if align_left else Vector2(64.0, 28.0)
	var point: Vector2 = Vector2(_level_bar_size.x * anchor.x, _level_bar_size.y * anchor.y)
	var origin_x: float = point.x if align_left else point.x - box.x * 0.5
	label.position = Vector2(floor(origin_x), floor(point.y - box.y * 0.5))
	label.size = box

func _add_hud_icon(bar: TextureRect, texture: Texture2D, center: Vector2, bar_size: Vector2) -> TextureRect:
	var icon: TextureRect = TextureRect.new()
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_place_hud_icon(icon, texture, center, bar_size)
	bar.add_child(icon)
	return icon

func _add_gem_icon(bar: TextureRect, texture: Texture2D, slot: Rect2, bar_size: Vector2) -> TextureRect:
	var icon: TextureRect = TextureRect.new()
	icon.texture = texture
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	var bar_scale: float = bar_size.x / SELECT_TEXTURE.get_size().x
	var raw_size: Vector2 = texture.get_size() * (bar_scale * GEM_ICON_SCALE)
	var icon_size: Vector2 = Vector2(round(raw_size.x), round(raw_size.y))
	var center: Vector2 = (slot.position + slot.size * 0.5) * bar_scale
	icon.position = Vector2(floor(center.x - icon_size.x * 0.5), floor(center.y - icon_size.y * 0.5))
	icon.size = icon_size
	bar.add_child(icon)
	return icon

func _icon_source_size(texture: Texture2D) -> Vector2:
	var native: Vector2 = texture.get_size()
	if texture == FIRE_GEM_TEXTURE and native.x > 0.0 and native.y > 0.0:
		var factor: float = minf(SLOT_GEM_HEIGHT / native.y, SLOT_GEM_MAX_WIDTH / native.x)
		return Vector2(round(native.x * factor), round(native.y * factor))
	if texture == ALANA_FACE_TEXTURE and native.y > 0.0:
		return Vector2(round(native.x * ALANA_FACE_HEIGHT / native.y), ALANA_FACE_HEIGHT)
	return native

func _place_hud_icon(icon: TextureRect, texture: Texture2D, center: Vector2, bar_size: Vector2) -> void:
	var icon_scale: float = bar_size.x / SELECT_TEXTURE.get_size().x
	var raw_size: Vector2 = _icon_source_size(texture) * icon_scale
	var icon_size: Vector2 = Vector2(round(raw_size.x), round(raw_size.y))
	var point: Vector2 = Vector2(bar_size.x * center.x, bar_size.y * center.y)
	icon.texture = texture
	icon.position = Vector2(floor(point.x - icon_size.x * 0.5), floor(point.y - icon_size.y * 0.5))
	icon.size = icon_size

func _create_hand_texture() -> Texture2D:
	if _hand_texture != null:
		return _hand_texture
	var h: int = HAND_PIXELS.size()
	var w: int = HAND_PIXELS[0].length()
	var img: Image = Image.create(w, h, false, Image.FORMAT_RGBA8)
	for y: int in range(h):
		var row: String = HAND_PIXELS[y]
		for x: int in range(w):
			var ch: String = row.substr(x, 1)
			var col: Color = Color(0, 0, 0, 0)
			if ch == "O":
				col = Color(0.08, 0.05, 0.10, 1.0)
			elif ch == "Y":
				col = Color(1.0, 0.92, 0.72, 1.0)
			elif ch == "C":
				col = Color(0.95, 0.71, 0.24, 1.0)
			img.set_pixel(x, y, col)
	_hand_texture = ImageTexture.create_from_image(img)
	return _hand_texture

func _ensure_level1_coach() -> void:
	if _coach_layer != null:
		return
	var area: Vector2 = get_viewport_rect().size
	_coach_layer = Control.new()
	_coach_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_coach_layer.position = Vector2.ZERO
	_coach_layer.size = area
	_coach_layer.z_index = 11
	add_child(_coach_layer)

	_coach_box = Panel.new()
	_coach_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var box_style: StyleBoxFlat = StyleBoxFlat.new()
	box_style.bg_color = Color(1.0, 0.85, 0.36, 0.14)
	box_style.border_color = Color(1.0, 0.85, 0.36, 1.0)
	box_style.set_border_width_all(2)
	box_style.set_corner_radius_all(4)
	_coach_box.add_theme_stylebox_override("panel", box_style)
	_coach_layer.add_child(_coach_box)

	_coach_pill = PanelContainer.new()
	_coach_pill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var pill_style: StyleBoxFlat = StyleBoxFlat.new()
	pill_style.bg_color = Color(0.08, 0.11, 0.19, 0.94)
	pill_style.border_color = Color(0.95, 0.71, 0.24, 1.0)
	pill_style.set_border_width_all(2)
	pill_style.set_corner_radius_all(4)
	pill_style.content_margin_left = 7.0
	pill_style.content_margin_right = 7.0
	pill_style.content_margin_top = 3.0
	pill_style.content_margin_bottom = 3.0
	_coach_pill.add_theme_stylebox_override("panel", pill_style)
	_coach_layer.add_child(_coach_pill)

	_coach_label = Label.new()
	_coach_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_coach_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_coach_label.add_theme_font_size_override("font_size", 11)
	_coach_label.add_theme_color_override("font_color", Color(1.0, 0.85, 0.36, 1.0))
	_coach_label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 1))
	_coach_label.add_theme_constant_override("outline_size", 2)
	_coach_pill.add_child(_coach_label)

	_coach_hand = TextureRect.new()
	_coach_hand.texture = _create_hand_texture()
	_coach_hand.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_coach_hand.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_coach_hand.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_coach_hand.size = Vector2(28.0, 28.0)
	_coach_hand.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_coach_layer.add_child(_coach_hand)

func _hide_level1_coach() -> void:
	if _coach_timer != null and not _coach_timer.is_stopped():
		_coach_timer.stop()
	if _coach_layer != null:
		_coach_layer.visible = false

func _refresh_level1_coach() -> void:
	if not _stage_hud_shown or _dialogue != null or _attacking or _victory_shown or _defeat_shown or _board == null or _board.grid == null:
		_hide_level1_coach()
		return
	if ProgressStore.attacks < ProgressStore.attack_allowance:
		_hide_level1_coach()
		return
	var target_cell: Vector2i = _first_earth_slime_cell()
	if target_cell.x < 0:
		_hide_level1_coach()
		return
	var area: Vector2 = get_viewport_rect().size
	var cell_pos: Vector2 = _board.to_global(Vector2(float(target_cell.x * _board.cell_size), float(target_cell.y * _board.row_pitch())))
	var target_rect: Rect2 = Rect2(cell_pos, Vector2(float(_board.cell_size), float(_board.row_pitch())))
	_ensure_level1_coach()
	_coach_box.position = Vector2(round(target_rect.position.x), round(target_rect.position.y))
	_coach_box.size = Vector2(round(target_rect.size.x), round(target_rect.size.y))
	_coach_label.text = tr(&"tutorial.coach.slime")
	_coach_pill.reset_size()
	var pill_size: Vector2 = _coach_pill.get_combined_minimum_size()
	var pill_x: float = clampf(round(target_rect.get_center().x - pill_size.x * 0.5), 8.0, maxf(8.0, area.x - pill_size.x - 8.0))
	var pill_y: float = round(target_rect.position.y - pill_size.y - 8.0)
	if pill_y < 54.0:
		pill_y = round(target_rect.end.y + 8.0)
	_coach_pill.position = Vector2(pill_x, pill_y)
	_coach_base_hand_pos = Vector2(round(target_rect.get_center().x - 4.0), round(target_rect.get_center().y + 4.0))
	_coach_hand.position = _coach_base_hand_pos
	_coach_tick = 0
	_coach_layer.visible = true
	if _coach_timer != null and _coach_timer.is_stopped():
		_coach_timer.start()

func _first_earth_slime_cell() -> Vector2i:
	var grid: GridState = _board.grid
	for y: int in range(grid.row_count()):
		for x: int in range(grid.column_count()):
			if grid.cell(x, y) != ElementKind.Id.NONE:
				return Vector2i(x, y)
	return Vector2i(-1, -1)

func _tick_level1_coach() -> void:
	if _coach_layer == null or not _coach_layer.visible:
		return
	_coach_tick += 1
	var bob: float = 4.0 if (_coach_tick % 4) >= 2 else 0.0
	_coach_hand.position = Vector2(_coach_base_hand_pos.x, _coach_base_hand_pos.y + bob)
	_coach_box.visible = (_coach_tick % 4) != 3
