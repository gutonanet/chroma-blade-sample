class_name CombatRules
extends RefCounted

enum Relation {
	ADVANTAGE,
	NEUTRAL,
	DISADVANTAGE,
}

const CONFIG_PATH: String = "res://config/combat.cfg"
const STONE_STRONG_DAMAGE: int = 3
const STONE_WEAK_DAMAGE: int = 1
const LAVA_STRONG_DAMAGE: int = 3
const LAVA_WEAK_DAMAGE: int = 1
const WOOD_STRONG_DAMAGE: int = 3
const WOOD_WEAK_DAMAGE: int = 1
const ICE_STRONG_DAMAGE: int = 3
const ICE_WEAK_DAMAGE: int = 1
const LIGHTNING_STRONG_DAMAGE: int = 5
const LIGHTNING_DAMAGE: int = 3
const LIGHTNING_SPLASH: int = 3
const ICE_WEAPON_STRONG_DAMAGE: int = 5
const ICE_WEAPON_DAMAGE: int = 3
const ICE_WEAPON_SPLASH: int = 3
const VEGETABLE_HEALTH: int = 1
const VEGETABLE_DAMAGE: int = 1
const GEM_DAMAGE: int = 1
const ANJI_DAMAGE: int = 4

static var _targets: Dictionary = {}
static var _damage: Dictionary = {}
static var _points: Dictionary = {}
static var _attack_critical_percent: int = 25
static var _special_critical_percent: int = 25
static var _loaded: bool = false

static func ensure() -> void:
	if _loaded:
		return
	_apply_fallback()
	var config: ConfigFile = ConfigFile.new()
	var error: Error = config.load(CONFIG_PATH)
	if error != OK:
		push_error("Não foi possível ler as regras de combate. Usando as regras padrão.")
		_loaded = true
		return
	for weapon: String in ["fire", "water", "earth", "wind"]:
		_targets[weapon] = String(config.get_value("matchup", weapon, ""))
	for kind: String in ["advantage", "neutral", "disadvantage", "splash"]:
		_damage[kind] = int(config.get_value("damage", kind, 0))
	for kind: String in ["advantage", "neutral", "disadvantage"]:
		_points[kind] = int(config.get_value("points", kind, 0))
	_damage["health"] = int(config.get_value("health", "slime", 5))
	_attack_critical_percent = int(config.get_value("attack", "critical", _attack_critical_percent))
	_special_critical_percent = int(config.get_value("special", "critical", _special_critical_percent))
	_loaded = true

static func relation(weapon: ElementKind.Id, target: ElementKind.Id) -> Relation:
	ensure()
	if weapon == ElementKind.Id.NONE or target == ElementKind.Id.NONE:
		return Relation.NEUTRAL
	if weapon == target:
		return Relation.DISADVANTAGE
	var weapon_name: String = String(ElementKind.name_of(weapon))
	var target_name: String = String(ElementKind.name_of(target))
	if String(_targets.get(weapon_name, "")) == target_name:
		return Relation.ADVANTAGE
	return Relation.NEUTRAL

static func slime_health() -> int:
	ensure()
	return maxi(1, int(_damage.get("health", 5)))

static func health_for(element: ElementKind.Id) -> int:
	if element == ElementKind.Id.VEGETABLE:
		return VEGETABLE_HEALTH
	return slime_health()

static func splash_damage() -> int:
	ensure()
	return maxi(0, int(_damage.get("splash", 0)))

static func roll_attack_critical() -> bool:
	ensure()
	return _roll_critical(_attack_critical_percent)

static func roll_special_critical() -> bool:
	ensure()
	return _roll_critical(_special_critical_percent)

static func _roll_critical(percent: int) -> bool:
	var clamped: int = clampi(percent, 0, 100)
	if clamped <= 0:
		return false
	return randi_range(1, 100) <= clamped

static func critical_damage(amount: int, critical: bool) -> int:
	if critical:
		return amount * 2
	return amount

static func is_gem(element: ElementKind.Id) -> bool:
	return element == ElementKind.Id.YELLOW_GEM or element == ElementKind.Id.BLUE_GEM or element == ElementKind.Id.PURPLE_GEM or element == ElementKind.Id.PINK_GEM

static func damage_against(weapon: ElementKind.Id, target: ElementKind.Id) -> int:
	ensure()
	if weapon == ElementKind.Id.LIGHTNING:
		if target == ElementKind.Id.NONE:
			return 0
		if target == ElementKind.Id.WATER or target == ElementKind.Id.WIND:
			return LIGHTNING_STRONG_DAMAGE
		return LIGHTNING_DAMAGE
	if weapon == ElementKind.Id.ICE:
		if target == ElementKind.Id.NONE:
			return 0
		if target == ElementKind.Id.FIRE or target == ElementKind.Id.EARTH:
			return ICE_WEAPON_STRONG_DAMAGE
		return ICE_WEAPON_DAMAGE
	if is_gem(target):
		if weapon == ElementKind.Id.NONE:
			return 0
		return GEM_DAMAGE
	if target == ElementKind.Id.STONE:
		if weapon == ElementKind.Id.FIRE or weapon == ElementKind.Id.WATER:
			return STONE_STRONG_DAMAGE
		if weapon == ElementKind.Id.EARTH or weapon == ElementKind.Id.WIND:
			return STONE_WEAK_DAMAGE
		return 0
	if target == ElementKind.Id.LAVA:
		if weapon == ElementKind.Id.WIND or weapon == ElementKind.Id.WATER:
			return LAVA_STRONG_DAMAGE
		if weapon == ElementKind.Id.FIRE or weapon == ElementKind.Id.EARTH:
			return LAVA_WEAK_DAMAGE
		return 0
	if target == ElementKind.Id.WOOD:
		if weapon == ElementKind.Id.FIRE or weapon == ElementKind.Id.EARTH:
			return WOOD_STRONG_DAMAGE
		if weapon == ElementKind.Id.WATER or weapon == ElementKind.Id.WIND:
			return WOOD_WEAK_DAMAGE
		return 0
	if target == ElementKind.Id.ICE:
		if weapon == ElementKind.Id.WATER or weapon == ElementKind.Id.WIND:
			return ICE_STRONG_DAMAGE
		if weapon == ElementKind.Id.NONE:
			return 0
		return ICE_WEAK_DAMAGE
	if target == ElementKind.Id.VEGETABLE:
		if weapon == ElementKind.Id.NONE:
			return 0
		return VEGETABLE_DAMAGE
	return damage_of(relation(weapon, target))

static func damage_of(kind: Relation) -> int:
	ensure()
	return int(_damage.get(_relation_key(kind), 1))

static func points_of(kind: Relation) -> int:
	ensure()
	return int(_points.get(_relation_key(kind), 1))

static func _apply_fallback() -> void:
	_targets = {
		"fire": "earth",
		"earth": "wind",
		"wind": "water",
		"water": "fire",
	}
	_damage = {
		"advantage": 5,
		"neutral": 3,
		"disadvantage": 0,
		"splash": 3,
		"health": 5,
	}
	_points = {
		"advantage": 5,
		"neutral": 3,
		"disadvantage": 0,
	}
	_attack_critical_percent = 25
	_special_critical_percent = 25

static func _relation_key(kind: Relation) -> String:
	match kind:
		Relation.ADVANTAGE:
			return "advantage"
		Relation.DISADVANTAGE:
			return "disadvantage"
		_:
			return "neutral"
