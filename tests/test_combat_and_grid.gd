extends SceneTree

var _added_events: int = 0
var _removed_events: int = 0

func _init() -> void:
	call_deferred("_run")

func _assert(condition: bool, message: String) -> void:
	if condition:
		return
	push_error("ASSERT FAILED: %s" % message)
	quit(1)

func _on_slime_added(_col: int, _row: int, _element: int) -> void:
	_added_events += 1

func _on_slime_removed(_col: int, _row: int) -> void:
	_removed_events += 1

func _run() -> void:
	CombatRules.ensure()
	_assert(CombatRules.damage_against(ElementKind.Id.FIRE, ElementKind.Id.EARTH) == 5, "Fire must deal 5 against Earth")
	_assert(CombatRules.damage_against(ElementKind.Id.FIRE, ElementKind.Id.FIRE) == 0, "Fire must deal 0 against Fire")
	_assert(CombatRules.splash_damage() == 3, "Splash damage must equal 3")

	var cfg: LevelConfig = LevelConfig.load_by_id(1)
	_assert(cfg != null, "level_01.tres must load")
	_assert(cfg.level_id == 1, "level_id must be 1")
	_assert(cfg.earth_slimes_total == 5, "Stage 1 sample must configure 5 Earth Slimes")
	_assert(cfg.max_concurrent_slimes == 5, "Stage 1 sample max_concurrent_slimes must be 5")

	var grid: GridState = GridState.new()
	grid.slime_added.connect(_on_slime_added)
	grid.slime_removed.connect(_on_slime_removed)
	grid.load_level(cfg)

	_assert(_added_events == 5, "Expected 5 slime_added signals on load")
	_assert(grid.occupied_count() == 5, "Expected 5 slimes on board")
	_assert(grid.pool_remaining() == 0, "Expected 0 slimes left in reserve pool")

	var cleared_steps: int = 0
	while not grid.is_cleared() and cleared_steps < 10:
		var target: Vector2i = _first_occupied_cell(grid)
		_assert(target.x >= 0, "Expected occupied Earth Slime cell")
		_assert(grid.cell(target.x, target.y) == ElementKind.Id.EARTH, "All slimes must be EARTH")
		grid.prepare_attack()
		grid.resolve_attack(target.x, target.y, ElementKind.Id.FIRE)
		cleared_steps += 1

	_assert(grid.is_cleared(), "Board must be cleared within 10 Fire attacks")
	_assert(_removed_events == 5, "Expected 5 slime_removed signals after clearing")
	print("[UnitTest] PASSED: CombatRules + LevelConfig + GridState (steps=%d, added=%d, removed=%d)" % [cleared_steps, _added_events, _removed_events])
	quit(0)

func _first_occupied_cell(grid: GridState) -> Vector2i:
	for y: int in range(grid.row_count()):
		for x: int in range(grid.column_count()):
			if grid.cell(x, y) != ElementKind.Id.NONE:
				return Vector2i(x, y)
	return Vector2i(-1, -1)
