class_name BoardView
extends Node2D

signal slime_wiggled

const SLIME_SCENE: PackedScene = preload("res://scenes/slime.tscn")

@export var cell_size: int = 32
@export var cell_height: int = 0
@export var slime_scale_size: int = 0

var grid: GridState

var _visuals: Dictionary[Vector2i, Slime] = {}
var _base_origin: Vector2 = Vector2.ZERO
var _base_cols: int = 5
var _base_rows: int = 5
var _base_width: int = 0
var _base_height: int = 0
var _base_slime: int = 0

func start_level(config: LevelConfig) -> void:
	_clear_visuals()
	_base_origin = position
	_base_cols = maxi(1, config.columns)
	_base_rows = maxi(1, config.rows)
	_base_width = _base_cols * cell_size
	_base_height = _base_rows * row_pitch()
	_base_slime = _slime_span()
	grid = GridState.new()
	grid.layout_changed.connect(_on_layout_changed)
	grid.slime_added.connect(_on_slime_added)
	grid.slime_removed.connect(_on_slime_removed)
	grid.slime_moved.connect(_on_slime_moved)
	grid.load_level(config)
	_persist_level(config)

func _on_layout_changed(columns: int, rows: int) -> void:
	if grid == null or columns <= 0 or rows <= 0:
		return
	if columns == _base_cols and rows == _base_rows:
		return
	cell_size = maxi(1, int(floor(float(_base_width) / float(columns))))
	cell_height = maxi(1, int(floor(float(_base_height) / float(rows))))
	slime_scale_size = maxi(1, int(floor(float(_base_slime) * float(_base_cols) / float(columns))))
	var bounds: Rect2i = grid.active_bounds()
	var active_w: int = bounds.size.x * cell_size
	var active_h: int = bounds.size.y * row_pitch()
	var offset_x: int = int(floor(float(_base_width - active_w) * 0.5)) - bounds.position.x * cell_size
	var offset_y: int = int(floor(float(_base_height - active_h) * 0.5)) - bounds.position.y * row_pitch()
	position = _base_origin + Vector2(float(offset_x), float(offset_y))

func _persist_level(config: LevelConfig) -> void:
	var tree: SceneTree = get_tree()
	if tree == null:
		return
	var store: Node = tree.root.get_node_or_null("ProgressStore")
	if store == null:
		return
	store.call("save_loaded_level", config.level_id, config.player_moves_allowed, config.special_attacks)

func _clear_visuals() -> void:
	for child: Node in get_children():
		child.queue_free()
	_visuals.clear()

func row_pitch() -> int:
	return cell_height if cell_height > 0 else cell_size

func _slime_span() -> int:
	return slime_scale_size if slime_scale_size > 0 else cell_size

func _on_slime_added(column: int, row: int, element: int) -> void:
	var slime: Slime = SLIME_SCENE.instantiate() as Slime
	add_child(slime)
	slime.setup(element as ElementKind.Id)
	slime.fit_to_cell(_slime_span())
	slime.position = _cell_position(column, row)
	slime.wiggled.connect(_on_slime_wiggled)
	_visuals[Vector2i(column, row)] = slime

func _on_slime_removed(column: int, row: int) -> void:
	var key: Vector2i = Vector2i(column, row)
	if not _visuals.has(key):
		return
	var slime: Slime = _visuals[key] as Slime
	_visuals.erase(key)
	slime.queue_free()

func _on_slime_moved(from_column: int, from_row: int, to_column: int, to_row: int) -> void:
	var from_key: Vector2i = Vector2i(from_column, from_row)
	if not _visuals.has(from_key):
		return
	var slime: Slime = _visuals[from_key] as Slime
	_visuals.erase(from_key)
	var to_key: Vector2i = Vector2i(to_column, to_row)
	_visuals[to_key] = slime
	slime.position = _cell_position(to_column, to_row)

func cell_at_global(global_position: Vector2) -> Vector2i:
	var local_position: Vector2 = to_local(global_position)
	return Vector2i(
		int(floor(local_position.x / float(cell_size))),
		int(floor(local_position.y / float(row_pitch())))
	)

func has_slime_at(cell: Vector2i) -> bool:
	return grid != null and grid.cell(cell.x, cell.y) != ElementKind.Id.NONE

func _on_slime_wiggled() -> void:
	slime_wiggled.emit()

func play_hit(cell: Vector2i) -> void:
	if not _visuals.has(cell):
		return
	var slime: Slime = _visuals[cell]
	slime.play_hit()

func show_attack_numbers(cell: Vector2i, weapon: ElementKind.Id) -> void:
	if grid == null:
		return
	grid.prepare_attack()
	var critical: bool = grid.attack_is_critical()
	for hit: Vector3i in grid.attack_hits(cell.x, cell.y, weapon):
		_spawn_floater(hit, critical)

func _spawn_floater(hit: Vector3i, critical: bool) -> void:
	var floater: DamageFloater = DamageFloater.new()
	floater.position = _cell_position(hit.x, hit.y)
	floater.z_index = 8
	add_child(floater)
	if critical and hit.z > 0:
		floater.play_critical(hit.z)
		return
	floater.play(hit.z)

func _cell_position(column: int, row: int) -> Vector2:
	return Vector2(
		float(column * cell_size + cell_size / 2),
		float(row * row_pitch() + row_pitch() / 2)
	)
