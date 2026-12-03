extends Node

const DEFAULT_PACE_SECONDS: float = 0.25

var _active: bool = false
var _speed: float = 1.0
var _pace: float = DEFAULT_PACE_SECONDS
var _report_dir: String = ""
var _shot_index: int = 0
var _shots: Array[Dictionary] = []

func _ready() -> void:
	var args: PackedStringArray = OS.get_cmdline_user_args()
	if not args.has("--autoplay"):
		return
	_active = true
	for arg: String in args:
		if arg.begins_with("--speed="):
			_speed = maxf(0.1, float(arg.substr(8)))
		elif arg.begins_with("--report-dir="):
			_report_dir = arg.substr(13).strip_edges()
	_pace = maxf(0.18, DEFAULT_PACE_SECONDS / _speed)
	if _report_dir.is_empty():
		var stamp: String = Time.get_datetime_string_from_system().replace(":", "-").replace("T", "_")
		_report_dir = ProjectSettings.globalize_path("res://report/autoplay_%s" % stamp)
	DirAccess.make_dir_recursive_absolute("%s/shots" % _report_dir)
	print("[Playtest] Autoplay started | speed=%.2f | report=%s" % [_speed, _report_dir])
	call_deferred("_run_demo_campaign")

func _run_demo_campaign() -> void:
	# 1. Start screen (real-time 3.0s intro lock cannot be shortened by --speed)
	await get_tree().create_timer(3.2).timeout
	await _capture("start_screen")
	await _tap(Vector2(180.0, 320.0))
	await _wait_step()

	# 2. Wait for Beach stage scene & advance opening dialogue (Elaine + Alana)
	var wait_tries: int = 0
	while (get_tree().current_scene == null or get_tree().current_scene.scene_file_path != "res://scenes/beach_screen.tscn") and wait_tries < 20:
		wait_tries += 1
		await _wait_step()
	var beach: Node = get_tree().current_scene
	_assert_true(beach != null and beach.scene_file_path == "res://scenes/beach_screen.tscn", "Expected beach_screen scene after start tap")
	await _capture("dialogue_opening")
	var guard: int = 0
	while beach.get("_dialogue") != null and guard < 60:
		guard += 1
		await _wait_step()
		await _tap(Vector2(180.0, 500.0))
	_assert_true(beach.get("_dialogue") == null, "Dialogue did not finish")
	await _wait_step()

	# 3. Verify 5 Earth Slimes on Stage 1 board and clear with Fire attacks
	var board: BoardView = beach.get("_board") as BoardView
	_assert_true(board != null and board.grid != null, "BoardView and GridState must be active")
	_assert_true(board.grid.occupied_count() == 5, "Expected 5 Earth Slimes on board")
	await _capture("combat_start")

	var turns: int = 0
	while not bool(beach.get("_victory_shown")) and turns < 10:
		var cell: Vector2i = _first_slime_cell(board.grid)
		if cell.x < 0:
			break
		var target_pos: Vector2 = board.to_global(Vector2(
			float(cell.x * board.cell_size + board.cell_size / 2),
			float(cell.y * board.row_pitch() + board.row_pitch() / 2)
		))
		await _tap(target_pos)
		if turns == 0:
			await get_tree().create_timer(0.16).timeout
			await _capture("fire_attack")
		await get_tree().create_timer(0.65).timeout
		turns += 1

	_assert_true(bool(beach.get("_victory_shown")), "Expected Victory Trophy after clearing 5 Earth Slimes")
	await get_tree().create_timer(0.5).timeout
	await _capture("victory_trophy")

	# 4. Tap trophy screen to return to opening start_screen
	await _tap(Vector2(180.0, 320.0))
	await _wait_step()
	var final_path: String = get_tree().current_scene.scene_file_path if get_tree().current_scene != null else ""
	_assert_true(final_path == "res://scenes/start_screen.tscn", "Expected return to start_screen.tscn")

	_write_html_report()
	print("[Playtest] Demo Stage 1 -> Victory Trophy PASSED! Report: %s/index.html" % _report_dir)
	get_tree().quit(0)

func _first_slime_cell(grid: GridState) -> Vector2i:
	for y: int in range(grid.row_count()):
		for x: int in range(grid.column_count()):
			if grid.cell(x, y) != ElementKind.Id.NONE:
				return Vector2i(x, y)
	return Vector2i(-1, -1)

func _tap(viewport_pos: Vector2) -> void:
	var vp_size: Vector2 = get_viewport().get_visible_rect().size
	var win_size: Vector2 = Vector2(get_tree().root.size)
	var pos: Vector2 = Vector2(viewport_pos.x * win_size.x / vp_size.x, viewport_pos.y * win_size.y / vp_size.y)
	var press: InputEventMouseButton = InputEventMouseButton.new()
	press.button_index = MOUSE_BUTTON_LEFT
	press.pressed = true
	press.position = pos
	press.global_position = pos
	get_tree().root.push_input(press)
	await get_tree().process_frame
	var release: InputEventMouseButton = InputEventMouseButton.new()
	release.button_index = MOUSE_BUTTON_LEFT
	release.pressed = false
	release.position = pos
	release.global_position = pos
	get_tree().root.push_input(release)
	await get_tree().process_frame

func _wait_step() -> void:
	await get_tree().create_timer(_pace).timeout

func _capture(label: String) -> void:
	_shot_index += 1
	await get_tree().process_frame
	await get_tree().process_frame
	var img: Image = get_viewport().get_texture().get_image()
	if img == null:
		return
	var filename: String = "%02d_%s.png" % [_shot_index, label]
	img.save_png("%s/shots/%s" % [_report_dir, filename])
	_shots.append({"file": filename, "label": label})

func _write_html_report() -> void:
	var cards: String = ""
	for entry: Dictionary in _shots:
		var f: String = str(entry.get("file", ""))
		var lbl: String = str(entry.get("label", ""))
		cards += "<figure style=\"margin:8px;display:inline-block;text-align:center\"><img src=\"shots/%s\" width=\"220\" style=\"image-rendering:pixelated;border:1px solid #444\"><figcaption>%s</figcaption></figure>\n" % [f, lbl]
	var html: String = "<!doctype html><html><body style=\"background:#101726;color:#eee;font-family:sans-serif;padding:16px\"><h1>Chroma Blade Sample — Autoplay Report</h1>%s</body></html>" % cards
	var file: FileAccess = FileAccess.open("%s/index.html" % _report_dir, FileAccess.WRITE)
	if file != null:
		file.store_string(html)

func _assert_true(cond: bool, msg: String) -> void:
	if cond:
		return
	push_error("[Playtest] FAILED: %s" % msg)
	get_tree().quit(1)
