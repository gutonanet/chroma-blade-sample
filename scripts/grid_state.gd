class_name GridState
extends RefCounted

signal slime_added(column: int, row: int, element: int)
signal slime_removed(column: int, row: int)
signal slime_moved(from_column: int, from_row: int, to_column: int, to_row: int)
signal boss_health_changed(health: int)
signal layout_changed(columns: int, rows: int)

const MAX_CELLS: int = 128
const DEFAULT_SHAPE_SIDE: int = 5
const BOARD_SHAPES: Array[Dictionary] = [
	{"name": "square", "cols": 5, "rows": ["XXXXX", "XXXXX", "XXXXX", "XXXXX", "XXXXX"]},
	{"name": "hexagon", "cols": 6, "rows": ["......", ".XXXX.", "XXXXXX", "XXXXXX", ".XXXX.", "......"]},
	{"name": "oval", "cols": 6, "rows": ["..XX..", ".XXXX.", "XXXXXX", "XXXXXX", ".XXXX.", "..XX.."]},
	{"name": "diamond", "cols": 6, "rows": ["..XX..", ".XXXX.", "XXXXXX", ".XXXX.", "..XX..", "......"]},
	{"name": "trapezoid", "cols": 6, "rows": ["..XX..", ".XXXX.", ".XXXX.", "XXXXXX", "XXXXXX", "......"]},
	{"name": "semicircle", "cols": 6, "rows": ["XXXX..", "XXXXX.", "XXXXXX", "XXXXX.", "XXXX..", "......"]},
	{"name": "concave_right", "cols": 6, "rows": [".XXXXX", "XXXXX.", "XXXX..", "XXXXX.", ".XXXXX", "......"]},
	{"name": "wave", "cols": 6, "rows": ["...XXX", "XX.XXX", "XXXXXX", "XXXXX.", "XXX...", "......"]},
	{"name": "chevron", "cols": 6, "rows": ["XXXX..", ".XXXX.", "..XXXX", ".XXXX.", "XXXX..", "......"]},
	{"name": "triangle_right", "cols": 6, "rows": ["XX....", "XXXX..", "XXXXXX", "XXXX..", "XX....", "......"]},
	{"name": "triangle_left", "cols": 6, "rows": ["....XX", "..XXXX", "XXXXXX", "..XXXX", "....XX", "......"]},
	{"name": "triangle_down", "cols": 6, "rows": ["XXXXXX", "XXXXXX", ".XXXX.", ".XXXX.", "..XX..", "......"]},
	{"name": "crescent", "cols": 6, "rows": ["XXXX..", "..XXXX", "...XXX", "..XXXX", "XXXX..", "......"]},
]
const NEIGHBORS: Array[Vector2i] = [
	Vector2i(-1, -1), Vector2i(0, -1), Vector2i(1, -1),
	Vector2i(-1, 0), Vector2i(1, 0),
	Vector2i(-1, 1), Vector2i(0, 1), Vector2i(1, 1),
]

var level_id: int = 0
var moves_allowed: int = 0
var shape_name: String = "square"

static var _last_shape_index: int = -1

var _columns: int = 1
var _rows: int = 1
var _cells: Array[int] = []
var _health: Array[int] = []
var _active_slots: Array[bool] = []
var _pool: Array[int] = []
var _max_concurrent: int = 0
var _boss_mode: bool = false
var _boss_health: int = 0
var _boss_miss_percent: int = 0
var _strike_ready: bool = false
var _strike_miss: bool = false
var _strike_critical: bool = false
var _strike_damage: int = 0
var _attack_ready: bool = false
var _attack_critical: bool = false
var _special_ready: bool = false
var _special_critical: bool = false

func column_count() -> int:
	return _columns

func row_count() -> int:
	return _rows

func load_level(config: LevelConfig) -> void:
	level_id = config.level_id
	moves_allowed = maxi(0, config.player_moves_allowed)
	_columns = maxi(1, config.columns)
	_rows = maxi(1, config.rows)
	while _columns * _rows > MAX_CELLS and _rows > 1:
		_rows -= 1
	while _columns * _rows > MAX_CELLS and _columns > 1:
		_columns -= 1
	_boss_mode = config.boss_health > 0
	var chosen_shape: int = -1
	if not _boss_mode and _columns == DEFAULT_SHAPE_SIDE and _rows == DEFAULT_SHAPE_SIDE and not BOARD_SHAPES.is_empty():
		chosen_shape = _pick_random_shape_index()
		var entry: Dictionary = BOARD_SHAPES[chosen_shape]
		var shape_cols: int = maxi(1, int(entry.get("cols", DEFAULT_SHAPE_SIDE)))
		var shape_rows: int = maxi(1, (entry.get("rows", []) as Array).size())
		_columns = shape_cols
		_rows = shape_rows
	var cell_count: int = _columns * _rows
	_active_slots.clear()
	_active_slots.resize(cell_count)
	_active_slots.fill(true)
	shape_name = "square"
	if chosen_shape >= 0:
		apply_shape_index(chosen_shape)
	_max_concurrent = mini(maxi(0, config.max_concurrent_slimes), _active_slot_count())
	_cells.clear()
	_cells.resize(cell_count)
	_cells.fill(ElementKind.Id.NONE)
	_health.clear()
	_health.resize(cell_count)
	_health.fill(0)
	_pool.clear()
	_strike_ready = false
	_clear_attack_roll()
	_clear_special_roll()
	layout_changed.emit(_columns, _rows)
	if _boss_mode:
		_boss_health = config.boss_health
		_boss_miss_percent = clampi(config.boss_miss_percent, 0, 100)
		_max_concurrent = 0
		return
	_boss_health = 0
	_boss_miss_percent = 0
	_add_to_pool(ElementKind.Id.FIRE, config.fire_slimes_total)
	_add_to_pool(ElementKind.Id.WATER, config.water_slimes_total)
	_add_to_pool(ElementKind.Id.EARTH, config.earth_slimes_total)
	_add_to_pool(ElementKind.Id.WIND, config.wind_slimes_total)
	_add_to_pool(ElementKind.Id.STONE, config.stone_slimes_total)
	_add_to_pool(ElementKind.Id.VEGETABLE, config.vegetable_slimes_total)
	_add_to_pool(ElementKind.Id.WOOD, config.wood_slimes_total)
	_add_to_pool(ElementKind.Id.ICE, config.ice_slimes_total)
	_add_to_pool(ElementKind.Id.YELLOW_GEM, config.yellow_gem_slimes_total)
	_add_to_pool(ElementKind.Id.BLUE_GEM, config.blue_gem_slimes_total)
	_add_to_pool(ElementKind.Id.PURPLE_GEM, config.purple_gem_slimes_total)
	_add_to_pool(ElementKind.Id.PINK_GEM, config.pink_gem_slimes_total)
	_add_to_pool(ElementKind.Id.LAVA, config.lava_slimes_total)
	_fill_to_capacity()

func health_at(column: int, row: int) -> int:
	if not _inside(column, row):
		return 0
	return _health[_index(column, row)]

func is_boss() -> bool:
	return _boss_mode

func boss_alive() -> bool:
	return _boss_mode and _boss_health > 0

func boss_health() -> int:
	return _boss_health

func boss_strike_missed() -> bool:
	return _strike_miss

func boss_strike_damage() -> int:
	return _strike_damage

func boss_strike_critical() -> bool:
	return _strike_critical

func prepare_attack() -> void:
	if _attack_ready:
		return
	_attack_ready = true
	_attack_critical = CombatRules.roll_attack_critical()

func attack_is_critical() -> bool:
	return _attack_critical

func prepare_special() -> void:
	if _special_ready:
		return
	_special_ready = true
	_special_critical = CombatRules.roll_special_critical()

func special_is_critical() -> bool:
	return _special_critical

func prepare_boss_strike(weapon: ElementKind.Id, special: bool) -> void:
	_strike_ready = true
	_strike_critical = false
	if not boss_alive() or weapon == ElementKind.Id.NONE:
		_strike_miss = false
		_strike_damage = 0
		return
	if special:
		if _boss_is_temple() and randi_range(1, 100) <= _boss_miss_percent:
			_strike_miss = true
			_strike_damage = 0
			return
		_strike_miss = false
		_strike_critical = CombatRules.roll_special_critical()
		var landed: int = _boss_special_damage(weapon)
		_strike_damage = CombatRules.critical_damage(landed, _strike_critical)
		return
	if randi_range(1, 100) <= _boss_miss_percent:
		_strike_miss = true
		_strike_damage = 0
		return
	_strike_miss = false
	var normal_landed: int = _boss_landed_damage(weapon)
	_strike_critical = normal_landed > 0 and CombatRules.roll_attack_critical()
	_strike_damage = CombatRules.critical_damage(normal_landed, _strike_critical)

func boss_anji_compatible() -> bool:
	return _boss_is_ice() or _boss_is_gem() or _boss_is_fire() or _boss_is_temple()

func boss_anji_special_damage() -> int:
	if not boss_anji_compatible():
		return 0
	if _boss_is_fire():
		return LevelConfig.FIRE_BOSS_ANJI_SPECIAL
	if _boss_is_temple():
		return LevelConfig.TEMPLE_BOSS_ANJI_SPECIAL
	return LevelConfig.ICE_BOSS_ANJI_SPECIAL

func prepare_anji_boss_strike(special: bool) -> void:
	_strike_ready = true
	_strike_critical = false
	if not boss_alive() or not boss_anji_compatible():
		_strike_miss = false
		_strike_damage = 0
		return
	if special:
		if _boss_is_temple() and randi_range(1, 100) <= _boss_miss_percent:
			_strike_miss = true
			_strike_damage = 0
			return
		_strike_miss = false
		_strike_critical = CombatRules.roll_special_critical()
		var landed: int = boss_anji_special_damage()
		_strike_damage = CombatRules.critical_damage(landed, _strike_critical)
		return
	if randi_range(1, 100) <= _boss_miss_percent:
		_strike_miss = true
		_strike_damage = 0
		return
	_strike_miss = false
	_strike_critical = CombatRules.roll_attack_critical()
	_strike_damage = CombatRules.critical_damage(CombatRules.ANJI_DAMAGE, _strike_critical)

func resolve_attack(column: int, row: int, weapon: ElementKind.Id) -> void:
	if _boss_mode:
		_apply_boss_strike()
		return
	if not _inside(column, row) or weapon == ElementKind.Id.NONE:
		_clear_attack_roll()
		return
	prepare_attack()
	var planned: Array[Vector3i] = _planned_attack_hits(column, row, weapon)
	_clear_attack_roll()
	var deaths: Array[Vector2i] = []
	for hit: Vector3i in planned:
		if _hurt(hit.x, hit.y, hit.z):
			deaths.append(Vector2i(hit.x, hit.y))
	for dead: Vector2i in deaths:
		_replace_in_place(dead.x, dead.y)

func attack_hits(column: int, row: int, weapon: ElementKind.Id) -> Array[Vector3i]:
	prepare_attack()
	return _planned_attack_hits(column, row, weapon)

func _planned_attack_hits(column: int, row: int, weapon: ElementKind.Id) -> Array[Vector3i]:
	var hits: Array[Vector3i] = []
	if not _inside(column, row) or weapon == ElementKind.Id.NONE:
		return hits
	var target: int = _cells[_index(column, row)]
	if target == ElementKind.Id.NONE:
		return hits
	if weapon == ElementKind.Id.LIGHTNING or weapon == ElementKind.Id.ICE:
		hits = _special_weapon_hits(column, row, weapon)
	elif _is_plain_target(target):
		hits.append(Vector3i(column, row, CombatRules.damage_against(weapon, target as ElementKind.Id)))
	else:
		var kind: CombatRules.Relation = CombatRules.relation(weapon, target as ElementKind.Id)
		hits.append(Vector3i(column, row, CombatRules.damage_of(kind)))
		if kind == CombatRules.Relation.ADVANTAGE:
			for offset: Vector2i in NEIGHBORS:
				var near_column: int = column + offset.x
				var near_row: int = row + offset.y
				if not _inside(near_column, near_row):
					continue
				if _cells[_index(near_column, near_row)] != target:
					continue
				hits.append(Vector3i(near_column, near_row, CombatRules.splash_damage()))
	for index: int in range(hits.size()):
		var base_hit: Vector3i = hits[index]
		hits[index] = Vector3i(base_hit.x, base_hit.y, CombatRules.critical_damage(base_hit.z, _attack_critical))
	return hits

func special_hits(weapon: ElementKind.Id) -> Array[Vector3i]:
	var hits: Array[Vector3i] = []
	if weapon == ElementKind.Id.NONE:
		return hits
	for row: int in range(_rows):
		for column: int in range(_columns):
			var target: int = _cells[_index(column, row)]
			if target == ElementKind.Id.NONE:
				continue
			hits.append(Vector3i(column, row, _special_amount(weapon, target as ElementKind.Id)))
	return hits

func resolve_anji_attack(column: int, row: int) -> void:
	if _boss_mode:
		_apply_boss_strike()
		return
	if not _inside(column, row):
		_clear_attack_roll()
		return
	var target: int = _cells[_index(column, row)]
	if target == ElementKind.Id.NONE:
		_clear_attack_roll()
		return
	prepare_attack()
	var amount: int = _anji_amount(target, false)
	_clear_attack_roll()
	if _hurt(column, row, amount):
		_replace_in_place(column, row)

func anji_attack_hits(column: int, row: int) -> Array[Vector3i]:
	var hits: Array[Vector3i] = []
	if not _inside(column, row):
		return hits
	var target: int = _cells[_index(column, row)]
	if target == ElementKind.Id.NONE:
		return hits
	prepare_attack()
	hits.append(Vector3i(column, row, _anji_amount(target, false)))
	return hits

func anji_special_hits() -> Array[Vector3i]:
	prepare_special()
	var hits: Array[Vector3i] = []
	for row: int in range(_rows):
		for column: int in range(_columns):
			var target: int = _cells[_index(column, row)]
			if target == ElementKind.Id.NONE:
				continue
			hits.append(Vector3i(column, row, _anji_amount(target, true)))
	return hits

func resolve_anji_special() -> void:
	if _boss_mode:
		_apply_boss_strike()
		return
	prepare_special()
	var planned: Array[Vector3i] = []
	for row: int in range(_rows):
		for column: int in range(_columns):
			var target: int = _cells[_index(column, row)]
			if target == ElementKind.Id.NONE:
				continue
			planned.append(Vector3i(column, row, _anji_amount(target, true)))
	_clear_special_roll()
	var deaths: Array[Vector2i] = []
	for hit: Vector3i in planned:
		if _hurt(hit.x, hit.y, hit.z):
			deaths.append(Vector2i(hit.x, hit.y))
	for dead: Vector2i in deaths:
		_replace_in_place(dead.x, dead.y)

func resolve_special(weapon: ElementKind.Id) -> void:
	if _boss_mode:
		_apply_boss_strike()
		return
	if weapon == ElementKind.Id.NONE:
		_clear_special_roll()
		return
	prepare_special()
	var planned: Array[Vector3i] = []
	for row: int in range(_rows):
		for column: int in range(_columns):
			var target: int = _cells[_index(column, row)]
			if target == ElementKind.Id.NONE:
				continue
			planned.append(Vector3i(column, row, _special_amount(weapon, target as ElementKind.Id)))
	_clear_special_roll()
	var deaths: Array[Vector2i] = []
	for hit: Vector3i in planned:
		if _hurt(hit.x, hit.y, hit.z):
			deaths.append(Vector2i(hit.x, hit.y))
	for dead: Vector2i in deaths:
		_replace_in_place(dead.x, dead.y)

func cell(column: int, row: int) -> int:
	if not _inside(column, row):
		return ElementKind.Id.NONE
	return _cells[_index(column, row)]

func occupied_count() -> int:
	var count: int = 0
	for element: int in _cells:
		if element != ElementKind.Id.NONE:
			count += 1
	return count

func pool_remaining() -> int:
	return _pool.size()

func is_cleared() -> bool:
	if _boss_mode:
		return _boss_health <= 0
	return occupied_count() == 0 and _pool.is_empty()

func pool_count(element: int) -> int:
	var count: int = 0
	for pooled: int in _pool:
		if pooled == element:
			count += 1
	return count

func max_concurrent() -> int:
	return _max_concurrent

func destroy_at(column: int, row: int) -> void:
	var cells: Array[Vector2i] = [Vector2i(column, row)]
	destroy_cells(cells)

func destroy_cells(cells: Array[Vector2i]) -> void:
	var removed_any: bool = false
	for cell_position: Vector2i in cells:
		if not _inside(cell_position.x, cell_position.y):
			continue
		var index: int = _index(cell_position.x, cell_position.y)
		if _cells[index] == ElementKind.Id.NONE:
			continue
		_cells[index] = ElementKind.Id.NONE
		_health[index] = 0
		removed_any = true
		slime_removed.emit(cell_position.x, cell_position.y)
	if not removed_any:
		return
	_apply_gravity()
	_fill_to_capacity()

func _add_to_pool(element: int, amount: int) -> void:
	var count: int = maxi(0, amount)
	for _slot: int in range(count):
		_pool.append(element)

func _fill_to_capacity() -> void:
	var guard: int = 0
	var cell_count: int = _columns * _rows
	while occupied_count() < _max_concurrent and not _pool.is_empty() and guard < cell_count:
		if not _spawn_one():
			return
		guard += 1

func _spawn_one() -> bool:
	if _pool.is_empty() or occupied_count() >= _max_concurrent:
		return false
	var open_columns: Array[int] = _columns_with_room()
	if open_columns.is_empty():
		return false
	var column: int = open_columns[randi_range(0, open_columns.size() - 1)]
	var spawn_row: int = _top_empty_active_row(column)
	if spawn_row < 0:
		return false
	var pool_index: int = randi_range(0, _pool.size() - 1)
	var element: int = _pool[pool_index]
	_pool.remove_at(pool_index)
	_set_slime(column, spawn_row, element)
	slime_added.emit(column, spawn_row, element)
	_apply_gravity()
	return true

func _columns_with_room() -> Array[int]:
	var columns: Array[int] = []
	for column: int in range(_columns):
		if _top_empty_active_row(column) >= 0:
			columns.append(column)
	return columns

func _apply_gravity() -> void:
	for column: int in range(_columns):
		var write_row: int = _rows - 1
		while write_row >= 0 and not _is_active(column, write_row):
			write_row -= 1
		for row: int in range(_rows - 1, -1, -1):
			if not _is_active(column, row):
				continue
			var element: int = _cells[_index(column, row)]
			if element == ElementKind.Id.NONE:
				continue
			if row != write_row and write_row >= 0:
				var source: int = _index(column, row)
				var destination: int = _index(column, write_row)
				_cells[destination] = element
				_health[destination] = _health[source]
				_cells[source] = ElementKind.Id.NONE
				_health[source] = 0
				slime_moved.emit(column, row, column, write_row)
			write_row -= 1
			while write_row >= 0 and not _is_active(column, write_row):
				write_row -= 1

func apply_shape_index(shape_index: int) -> void:
	var count: int = BOARD_SHAPES.size()
	if count <= 0:
		return
	var safe_index: int = clampi(shape_index, 0, count - 1)
	var entry: Dictionary = BOARD_SHAPES[safe_index]
	var target_cols: int = maxi(1, int(entry.get("cols", DEFAULT_SHAPE_SIDE)))
	var pattern: Array = entry.get("rows", [])
	var target_rows: int = maxi(1, pattern.size())
	_columns = target_cols
	_rows = target_rows
	var needed: int = _columns * _rows
	if _cells.size() != needed:
		_cells.resize(needed)
		_cells.fill(ElementKind.Id.NONE)
	if _health.size() != needed:
		_health.resize(needed)
		_health.fill(0)
	if _active_slots.size() != needed:
		_active_slots.resize(needed)
	_active_slots.fill(true)
	shape_name = str(entry.get("name", "square"))
	for row: int in range(_rows):
		var row_str: String = str(pattern[row]) if row < pattern.size() else ""
		for column: int in range(_columns):
			var ch: String = row_str.substr(column, 1) if column < row_str.length() else "X"
			_active_slots[_index(column, row)] = ch == "X"

func _pick_random_shape_index() -> int:
	var count: int = BOARD_SHAPES.size()
	if count <= 1:
		return 0
	var picked: int = randi_range(0, count - 1)
	if picked == _last_shape_index:
		picked = (picked + randi_range(1, count - 1)) % count
	_last_shape_index = picked
	return picked

func _active_slot_count() -> int:
	var total: int = 0
	for active: bool in _active_slots:
		if active:
			total += 1
	return total

func active_bounds() -> Rect2i:
	var min_col: int = _columns
	var min_row: int = _rows
	var max_col: int = -1
	var max_row: int = -1
	for row: int in range(_rows):
		for column: int in range(_columns):
			if not _is_active(column, row):
				continue
			min_col = mini(min_col, column)
			min_row = mini(min_row, row)
			max_col = maxi(max_col, column)
			max_row = maxi(max_row, row)
	if max_col < min_col or max_row < min_row:
		return Rect2i(0, 0, _columns, _rows)
	return Rect2i(min_col, min_row, max_col - min_col + 1, max_row - min_row + 1)

func _is_active(column: int, row: int) -> bool:
	if not _inside(column, row):
		return false
	var index: int = _index(column, row)
	if index < 0 or index >= _active_slots.size():
		return true
	return _active_slots[index]

func _top_empty_active_row(column: int) -> int:
	for row: int in range(_rows):
		if not _is_active(column, row):
			continue
		if _cells[_index(column, row)] == ElementKind.Id.NONE:
			return row
	return -1

func _special_amount(weapon: ElementKind.Id, target: ElementKind.Id) -> int:
	return CombatRules.critical_damage(CombatRules.damage_against(weapon, target), _special_critical)

func _clear_attack_roll() -> void:
	_attack_ready = false
	_attack_critical = false

func _clear_special_roll() -> void:
	_special_ready = false
	_special_critical = false

func _boss_is_wind() -> bool:
	return level_id == LevelConfig.WIND_BOSS_LEVEL

func _boss_is_wood() -> bool:
	return level_id == LevelConfig.WOOD_BOSS_LEVEL

func _boss_is_ice() -> bool:
	return level_id == LevelConfig.ICE_BOSS_LEVEL

func _boss_is_gem() -> bool:
	return level_id == LevelConfig.GEM_BOSS_LEVEL

func _boss_is_fire() -> bool:
	return level_id == LevelConfig.FIRE_BOSS_LEVEL

func _boss_is_temple() -> bool:
	return level_id == LevelConfig.TEMPLE_BOSS_LEVEL

func _boss_special_damage(weapon: ElementKind.Id) -> int:
	if _boss_is_temple():
		return LevelConfig.TEMPLE_BOSS_SPECIAL_DAMAGE
	if _boss_is_fire():
		if weapon == ElementKind.Id.WATER or weapon == ElementKind.Id.ICE:
			return LevelConfig.FIRE_BOSS_SPECIAL_STRONG
		return LevelConfig.FIRE_BOSS_SPECIAL_OTHER
	if _boss_is_gem():
		return LevelConfig.GEM_BOSS_SPECIAL_DAMAGE
	if _boss_is_ice():
		if weapon == ElementKind.Id.WATER or weapon == ElementKind.Id.WIND:
			return LevelConfig.ICE_BOSS_SPECIAL_STRONG
		return LevelConfig.ICE_BOSS_SPECIAL_OTHER
	if _boss_is_wood():
		if weapon == ElementKind.Id.FIRE or weapon == ElementKind.Id.EARTH:
			return LevelConfig.WOOD_BOSS_SPECIAL_STRONG
		return LevelConfig.WOOD_BOSS_SPECIAL_OTHER
	if _boss_is_wind():
		if weapon == ElementKind.Id.EARTH:
			return LevelConfig.WIND_BOSS_SPECIAL_EARTH
		return LevelConfig.WIND_BOSS_SPECIAL_OTHER
	if weapon == ElementKind.Id.FIRE:
		return LevelConfig.BOSS_SPECIAL_DAMAGE
	return _boss_landed_damage(weapon)

func _boss_landed_damage(weapon: ElementKind.Id) -> int:
	if _boss_is_temple():
		if weapon == ElementKind.Id.NONE:
			return 0
		return LevelConfig.TEMPLE_BOSS_HEROINE_DAMAGE
	if _boss_is_fire():
		match weapon:
			ElementKind.Id.WATER, ElementKind.Id.ICE:
				return LevelConfig.FIRE_BOSS_STRONG_DAMAGE
			ElementKind.Id.LIGHTNING:
				return LevelConfig.FIRE_BOSS_LIGHTNING_DAMAGE
			ElementKind.Id.EARTH, ElementKind.Id.WIND:
				return LevelConfig.FIRE_BOSS_NEUTRAL_DAMAGE
			_:
				return 0
	if _boss_is_gem():
		match weapon:
			ElementKind.Id.LIGHTNING, ElementKind.Id.ICE:
				return LevelConfig.GEM_BOSS_LIGHTNING_DAMAGE
			ElementKind.Id.FIRE, ElementKind.Id.WATER, ElementKind.Id.EARTH, ElementKind.Id.WIND:
				return LevelConfig.GEM_BOSS_WEAK_DAMAGE
			_:
				return 0
	if _boss_is_ice():
		match weapon:
			ElementKind.Id.WATER, ElementKind.Id.WIND:
				return LevelConfig.ICE_BOSS_STRONG_DAMAGE
			ElementKind.Id.FIRE, ElementKind.Id.EARTH:
				return LevelConfig.ICE_BOSS_WEAK_DAMAGE
			_:
				return 0
	if _boss_is_wood():
		match weapon:
			ElementKind.Id.FIRE, ElementKind.Id.EARTH:
				return LevelConfig.WOOD_BOSS_STRONG_DAMAGE
			ElementKind.Id.WATER, ElementKind.Id.WIND:
				return LevelConfig.WOOD_BOSS_WEAK_DAMAGE
			_:
				return 0
	if _boss_is_wind():
		match weapon:
			ElementKind.Id.EARTH:
				return LevelConfig.WIND_BOSS_EARTH_DAMAGE
			ElementKind.Id.FIRE, ElementKind.Id.WATER:
				return LevelConfig.WIND_BOSS_NEUTRAL_DAMAGE
			_:
				return 0
	match weapon:
		ElementKind.Id.FIRE:
			return LevelConfig.BOSS_FIRE_DAMAGE
		ElementKind.Id.WATER, ElementKind.Id.WIND:
			return LevelConfig.BOSS_NEUTRAL_DAMAGE
		_:
			return 0

func _apply_boss_strike() -> void:
	if not _strike_ready:
		return
	_strike_ready = false
	if _strike_miss or _strike_damage <= 0 or not boss_alive():
		return
	_boss_health = maxi(0, _boss_health - _strike_damage)
	boss_health_changed.emit(_boss_health)

func _special_weapon_hits(column: int, row: int, weapon: ElementKind.Id) -> Array[Vector3i]:
	var hits: Array[Vector3i] = []
	var target: int = _cells[_index(column, row)]
	hits.append(Vector3i(column, row, CombatRules.damage_against(weapon, target as ElementKind.Id)))
	var splash_first: ElementKind.Id = ElementKind.Id.FIRE if weapon == ElementKind.Id.ICE else ElementKind.Id.WATER
	var splash_second: ElementKind.Id = ElementKind.Id.EARTH if weapon == ElementKind.Id.ICE else ElementKind.Id.WIND
	var splash_amount: int = CombatRules.ICE_WEAPON_SPLASH if weapon == ElementKind.Id.ICE else CombatRules.LIGHTNING_SPLASH
	for offset: Vector2i in NEIGHBORS:
		var near_column: int = column + offset.x
		var near_row: int = row + offset.y
		if not _inside(near_column, near_row):
			continue
		var near_target: int = _cells[_index(near_column, near_row)]
		if near_target != splash_first and near_target != splash_second:
			continue
		hits.append(Vector3i(near_column, near_row, splash_amount))
	return hits

func _anji_amount(_target: int, special: bool) -> int:
	var critical: bool = _special_critical if special else _attack_critical
	return CombatRules.critical_damage(CombatRules.ANJI_DAMAGE, critical)

func _is_plain_target(target: int) -> bool:
	return target == ElementKind.Id.STONE or target == ElementKind.Id.LAVA or target == ElementKind.Id.VEGETABLE or target == ElementKind.Id.WOOD or target == ElementKind.Id.ICE or CombatRules.is_gem(target as ElementKind.Id)

func _hurt(column: int, row: int, amount: int) -> bool:
	var index: int = _index(column, row)
	if _cells[index] == ElementKind.Id.NONE or amount <= 0:
		return false
	_health[index] = maxi(0, _health[index] - amount)
	return _health[index] <= 0

func _replace_in_place(column: int, row: int) -> void:
	var index: int = _index(column, row)
	if _cells[index] == ElementKind.Id.NONE:
		return
	_cells[index] = ElementKind.Id.NONE
	_health[index] = 0
	slime_removed.emit(column, row)
	if _pool.is_empty():
		return
	var pool_index: int = randi_range(0, _pool.size() - 1)
	var element: int = _pool[pool_index]
	_pool.remove_at(pool_index)
	_set_slime(column, row, element)
	slime_added.emit(column, row, element)

func _set_slime(column: int, row: int, element: int) -> void:
	var index: int = _index(column, row)
	_cells[index] = element
	_health[index] = CombatRules.health_for(element as ElementKind.Id)

func _index(column: int, row: int) -> int:
	return row * _columns + column

func _inside(column: int, row: int) -> bool:
	return column >= 0 and column < _columns and row >= 0 and row < _rows
