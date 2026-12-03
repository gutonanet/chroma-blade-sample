extends Node

signal progress_changed

const DEFAULT_LEVEL: int = 1
const DEFAULT_ATTACKS: int = 10
const DEFAULT_LIVES: int = 3
const ATTACKER_ALANA: StringName = &"alana"
const ELEMENT_FIRE: StringName = &"fire"

var level: int = DEFAULT_LEVEL
var attacks: int = DEFAULT_ATTACKS
var lives: int = DEFAULT_LIVES
var attack_allowance: int = DEFAULT_ATTACKS
var special_attacks: int = 0
var special_allowance: int = 0
var out_of_lives: bool = false
var opening_intro_seen: bool = false
var attacker_id: StringName = ATTACKER_ALANA
var element_id: StringName = ELEMENT_FIRE
var alana_element: StringName = ELEMENT_FIRE

func _ready() -> void:
	reset_demo_run()

func reset_demo_run() -> void:
	level = DEFAULT_LEVEL
	attack_allowance = DEFAULT_ATTACKS
	attacks = DEFAULT_ATTACKS
	lives = DEFAULT_LIVES
	special_attacks = 0
	special_allowance = 0
	out_of_lives = false
	opening_intro_seen = false
	attacker_id = ATTACKER_ALANA
	element_id = ELEMENT_FIRE
	alana_element = ELEMENT_FIRE
	progress_changed.emit()

func lives_cap_for(_stage_level: int) -> int:
	return DEFAULT_LIVES

func seconds_until_next_life() -> int:
	return 0

func seconds_until_next_special() -> int:
	return 0

func needs_opening_intro() -> bool:
	return not opening_intro_seen and level == DEFAULT_LEVEL

func mark_opening_intro_seen() -> void:
	opening_intro_seen = true

func save_loaded_level(stage_level: int, allowed_attacks: int, _allowed_specials: int = 0) -> void:
	level = maxi(1, stage_level)
	attack_allowance = maxi(1, allowed_attacks)
	attacks = attack_allowance
	lives = DEFAULT_LIVES
	out_of_lives = false
	progress_changed.emit()

func spend_attack() -> void:
	if attacks > 0:
		attacks -= 1
	progress_changed.emit()

func spend_life() -> void:
	if lives <= 0:
		return
	lives -= 1
	if lives <= 0:
		out_of_lives = true
	progress_changed.emit()

func retry_current_level() -> void:
	lives = DEFAULT_LIVES
	attacks = attack_allowance
	out_of_lives = false
	progress_changed.emit()
