extends Control

const TOUCH_TO_START_KEY: StringName = &"ui.touch_to_start"
const BEACH_SCENE: PackedScene = preload("res://scenes/beach_screen.tscn")
const INTRO_LOCK_SECONDS: float = 3.0

@onready var _prompt_label: Label = $Margin/Layout/PromptLabel

var _ready_to_start: bool = false
var _stage_requested: bool = false

func _ready() -> void:
	ProgressStore.reset_demo_run()
	Music.play_theme()
	_prompt_label.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_ALWAYS
	_prompt_label.text = TOUCH_TO_START_KEY
	_prompt_label.modulate.a = 0.0
	await get_tree().create_timer(INTRO_LOCK_SECONDS).timeout
	if not is_inside_tree():
		return
	_ready_to_start = true
	_prompt_label.modulate.a = 1.0

func _input(event: InputEvent) -> void:
	if not _ready_to_start or _stage_requested or not _is_screen_press(event):
		return
	_stage_requested = true
	get_viewport().set_input_as_handled()
	var change_error: Error = get_tree().change_scene_to_packed(BEACH_SCENE)
	if change_error != OK:
		_stage_requested = false
		push_error("Failed to open stage scene: %s" % error_string(change_error))

func _is_screen_press(event: InputEvent) -> bool:
	if event is InputEventScreenTouch:
		return (event as InputEventScreenTouch).pressed
	if event is InputEventMouseButton:
		var mouse_event: InputEventMouseButton = event as InputEventMouseButton
		return mouse_event.pressed and mouse_event.button_index == MOUSE_BUTTON_LEFT
	return false
