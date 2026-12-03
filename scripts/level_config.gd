class_name LevelConfig
extends Resource

@export var level_id: int = 1
@export var player_moves_allowed: int = 10
@export var special_attacks: int = 0
@export var columns: int = 5
@export var rows: int = 5
@export var max_concurrent_slimes: int = 25
@export var fire_slimes_total: int = 6
@export var water_slimes_total: int = 6
@export var earth_slimes_total: int = 6
@export var wind_slimes_total: int = 6
@export var stone_slimes_total: int = 0
@export var vegetable_slimes_total: int = 0
@export var wood_slimes_total: int = 0
@export var ice_slimes_total: int = 0
@export var yellow_gem_slimes_total: int = 0
@export var blue_gem_slimes_total: int = 0
@export var purple_gem_slimes_total: int = 0
@export var pink_gem_slimes_total: int = 0
@export var lava_slimes_total: int = 0
@export var boss_health: int = 0
@export var boss_miss_percent: int = 0

const LEVEL_COUNT: int = 150
const BOARD_SIZE: int = 5
const BASE_ATTACKS: int = 10
const AUTHORED_LEVELS: int = 10
const AUTHORED_SLIME_TOTALS: Array[int] = [24, 40, 44, 48, 52, 95, 101, 108, 114, 143]
const SAVANNA_FIRST_LEVEL: int = 21
const SAVANNA_LAST_LEVEL: int = 40
const PLATEAU_ATTACKS: int = 20
const PLATEAU_FIRST_LEVEL: int = 11
const PLATEAU_LAST_LEVEL: int = 19
const STONE_BAND_FIRST_LEVEL: int = 21
const STONE_BAND_LAST_LEVEL: int = 29
const STONE_BAND_ELEMENT_SLIMES: int = 28
const STONE_BAND_FIRE_SLIMES: int = 28
const STONE_BAND_STONE_SLIMES: int = 26
const STONE_BAND_ELEMENT_SLIMES_25: int = 30
const STONE_BAND_WIND_SLIMES_25: int = 29
const STONE_BAND_STONE_SLIMES_25: int = 23
const EARTH_SPECIAL_LEVEL: int = 30
const EARTH_LEVEL_ELEMENT_SLIMES: int = 31
const EARTH_LEVEL_WIND_SLIMES: int = 31
const EARTH_LEVEL_STONE_SLIMES: int = 34
const VEGETABLE_BAND_FIRST_LEVEL: int = 31
const VEGETABLE_BAND_LAST_LEVEL: int = 39
const VEGETABLE_BAND_TOTALS: Array[int] = [161, 161, 161, 161, 161, 161, 161, 161, 161]
const FOREST_FIRST_LEVEL: int = 41
const FOREST_LAST_LEVEL: int = 49
const WIND_SPECIAL_LEVEL: int = 41
const FOREST_BAND_TOTALS: Array[int] = [194, 194, 194, 194, 194, 197, 197, 197, 197]
const WOOD_BAND_FIRST_LEVEL: int = 50
const WOOD_BAND_LAST_LEVEL: int = 59
const WOOD_BAND_TOTALS: Array[int] = [184, 189, 189, 189, 189, 189, 193, 193, 193, 193]
const WIND_BOSS_LEVEL: int = 40
const WIND_BOSS_HEALTH: int = 606
const WIND_BOSS_MISS_PERCENT: int = 30
const WIND_BOSS_EARTH_DAMAGE: int = 5
const WIND_BOSS_NEUTRAL_DAMAGE: int = 3
const WIND_BOSS_SPECIAL_EARTH: int = 25
const WIND_BOSS_SPECIAL_OTHER: int = 10
const WOOD_BOSS_LEVEL: int = 60
const WOOD_BOSS_HEALTH: int = 536
const WOOD_BOSS_MISS_PERCENT: int = 30
const WOOD_BOSS_STRONG_DAMAGE: int = 3
const WOOD_BOSS_WEAK_DAMAGE: int = 1
const WOOD_BOSS_SPECIAL_STRONG: int = 25
const WOOD_BOSS_SPECIAL_OTHER: int = 10
const WOOD_BOSS_ATTACKS: int = 23
const WATERFALL_FIRST_LEVEL: int = 61
const WATERFALL_LAST_LEVEL: int = 80
const WATERFALL_BAND_LAST_LEVEL: int = 70
const WATERFALL_BAND_ATTACKS: int = 25
const WATERFALL_BAND_TOTAL: int = 215
const ICE_BAND_FIRST_LEVEL: int = 71
const ICE_BAND_LAST_LEVEL: int = 79
const ICE_BAND_TOTAL: int = 207
const ICE_BOSS_LEVEL: int = 80
const CAVE_FIRST_LEVEL: int = 81
const CAVE_LAST_LEVEL: int = 100
const CAVE_BAND_LAST_LEVEL: int = 89
const CAVE_BAND_TOTAL: int = 212
const GEM_BAND_FIRST_LEVEL: int = 90
const GEM_BAND_LAST_LEVEL: int = 99
const GEM_BAND_TOTAL: int = 208
const GEM_BOSS_LEVEL: int = 100
const VULCAN_FIRST_LEVEL: int = 101
const VULCAN_LAST_LEVEL: int = 110
const VULCAN_BAND_TOTAL: int = 208
const VULCAN_BAND_ATTACKS: int = 25
const LAVA_BAND_FIRST_LEVEL: int = 111
const LAVA_BAND_LAST_LEVEL: int = 119
const LAVA_BAND_TOTAL: int = 208
const FIRE_BOSS_LEVEL: int = 120
const FIRE_BOSS_HEALTH: int = 781
const FIRE_BOSS_MISS_PERCENT: int = 30
const FIRE_BOSS_STRONG_DAMAGE: int = 5
const FIRE_BOSS_LIGHTNING_DAMAGE: int = 3
const FIRE_BOSS_NEUTRAL_DAMAGE: int = 3
const FIRE_BOSS_SPECIAL_STRONG: int = 25
const FIRE_BOSS_SPECIAL_OTHER: int = 10
const FIRE_BOSS_ANJI_SPECIAL: int = 20
const TEMPLE_FIRST_LEVEL: int = 121
const TEMPLE_BOSS_LEVEL: int = 121
const TEMPLE_BOSS_HEALTH: int = 577
const TEMPLE_BOSS_MISS_PERCENT: int = 30
const TEMPLE_BOSS_HEROINE_DAMAGE: int = 3
const TEMPLE_BOSS_SPECIAL_DAMAGE: int = 15
const TEMPLE_BOSS_ANJI_SPECIAL: int = 20
const GEM_BOSS_HEALTH: int = 676
const GEM_BOSS_MISS_PERCENT: int = 30
const GEM_BOSS_WEAK_DAMAGE: int = 1
const GEM_BOSS_LIGHTNING_DAMAGE: int = 3
const GEM_BOSS_SPECIAL_DAMAGE: int = 25
const ICE_BOSS_HEALTH: int = 671
const ICE_BOSS_MISS_PERCENT: int = 30
const ICE_BOSS_STRONG_DAMAGE: int = 3
const ICE_BOSS_WEAK_DAMAGE: int = 1
const ICE_BOSS_SPECIAL_STRONG: int = 25
const ICE_BOSS_SPECIAL_OTHER: int = 10
const ICE_BOSS_ANJI_SPECIAL: int = 20
const ICE_BOSS_ATTACKS: int = 25
const SPECIAL_ATTACKS_FROM_LEVEL_10: int = 2
const SPECIAL_ATTACKS_FROM_LEVEL_21: int = 4
const SPECIAL_ATTACKS_FROM_LEVEL_30: int = 6
const SPECIAL_ATTACKS_FROM_LEVEL_41: int = 8
# Do nível 1 ao 40 os ataques ficam entre 10 e 20, e as vidas entre 3 e 5
# (3 até o nível 5, 5 a partir do 6). Cada especial liberado soma 2 cargas:
# fogo no 10, água no 21 e terra no 30, então são 2, 4 e 6.
# Do nível 81 em diante: slimes = offset + slope * (ataques * vidas).
# Cerca de 65% de conclusão para quem sempre ataca com o elemento em vantagem.
# Os níveis 11 a 19 ficam em 120 slimes, 20 ataques e 5 vidas. Do 10 ao 20
# só a joia de fogo está liberada, com 2 especiais.
# Níveis 2 a 10: quem sempre golpeia o elemento em vantagem, e no nível 10
# gasta os 2 especiais de fogo antes, fica o mais perto possível de 75%.
# O crítico de 25% entra nessa conta. Um slime a mais muda a chance de uma vez,
# então o inteiro escolhido fica entre cerca de 68% e 85%.
# Nível 20: chefe de terra. Fogo tira 5, água e vento tiram 2, especial de fogo tira 25.
# 30% dos ataques normais falham. Com 20 ataques, 5 vidas, 2 especiais e críticos
# de 25% em ataques e especiais, 491 de vida fica perto de 60% (57,52%).
# Níveis 21 a 30: 20 ataques e 5 vidas. O slime de pedra tem 5 de vida;
# fogo e água tiram 3, terra e vento tiram 1. Cada especial sai na joia de fogo,
# água ou, no nível 30, terra que mais economiza ataques. Com o crítico de 25%,
# 28 de cada elemento e 26 de pedra deixam os níveis 21 a 24, com 4 especiais,
# em cerca de 72%. Nos níveis 25 a 29, 4 especiais, 30 de fogo, água e terra,
# 29 de vento e 23 de pedra ficam em cerca de 72%. No nível 30 a joia de terra
# entra e as cargas sobem para 6; 31 de cada elemento e 34 de pedra ficam em
# cerca de 68%.
# Níveis 31 a 39: o vegetal tem 1 de vida e morre com qualquer ataque, sem respingo.
# Os ataques ficam em 20, com 5 vidas e 6 especiais. 33 de fogo e 32 de cada outro
# tipo, vegetal incluído, é o total mais perto de 70%. Um slime a menos sobe para
# cerca de 77%.
# Nível 40: chefe de vento, a serpente de duas cabeças. Terra tira 5, fogo e água
# tiram 2, vento tira 0. O especial de terra tira 25 e os outros especiais tiram 10.
# 30% dos ataques normais falham. Com 20 ataques, 5 vidas, 6 especiais e críticos
# de 25%, 606 de vida deixa quem sempre usa terra com cerca de 65% (65,09%).
# Níveis 41 a 59: 5 vidas e 8 especiais. Os ataques sobem de 20 a 23:
# 20 nas fases 41 a 45, 21 nas 46 a 50, 22 nas 51 a 55 e 23 nas 56 a 59.
# Níveis 41 a 49: floresta. Os seis slimes entram juntos. Com 20 ataques o
# total mais perto de 65% é 194 (cerca de 64%). Com 21 ataques é 197
# (cerca de 68%).
# Níveis 50 a 59: o slime de madeira tem 5 de vida e não respinga.
# Fogo e terra tiram 3. Água e vento tiram 1. Os sete slimes entram juntos.
# Com 21 ataques o total é 184 (65%). Com 22 ataques é 189 (cerca de 63%).
# Com 23 ataques é 193 (cerca de 62%). Um slime a mais derruba a chance de uma vez.
# Nível 60: chefe de madeira, o javali. Fogo e terra tiram 3, água e vento tiram 1.
# O especial de fogo ou de terra tira 25 e os outros especiais tiram 10.
# 30% dos ataques normais falham. Com 23 ataques, 5 vidas, 8 especiais e críticos
# de 25%, 536 de vida deixa quem usa fogo ou terra com cerca de 65% (65,16%).
# Níveis 61 a 70: cachoeira. 25 ataques, 5 vidas e 8 especiais. A Anji tira 4
# de qualquer slime, sem respingo, e o especial dela também tira 4 (8 no crítico)
# de cada slime visível. Os sete slimes entram juntos. O total mais perto de 65%
# é 215 (cerca de 67%). Um slime a mais cai para cerca de 61%.
# Níveis 71 a 79: cachoeira, com o slime de gelo. 25 ataques, 5 vidas e 8
# especiais. Água e vento tiram 3. Fogo, terra e os demais ataques tiram 1.
# A Anji continua tirando 4 (8 no crítico). O gelo não respinga. Os oito
# slimes entram juntos. O total mais perto de 65% é 207 (cerca de 64%).
# Um slime a mais cai para cerca de 57%.
# Nível 80: chefe de gelo, a tartaruga. Água e vento tiram 3, fogo e terra tiram 1.
# O especial de água ou de vento tira 25 e os outros especiais tiram 10.
# A Anji tira 4 no ataque e 20 no especial (40 no crítico). O crítico de 25%
# dobra qualquer especial. 30% dos ataques normais falham, inclusive o da Anji.
# Com 25 ataques, 5 vidas, 8 especiais e críticos de 25%, 671 de vida deixa
# quem usa a Anji nos ataques e água ou vento nos especiais perto de 64% (63,91%).
# Níveis 81 a 89: caverna. 25 ataques, 5 vidas e 8 especiais. Os oito slimes
# entram juntos. O relâmpago da Lara tira 5 de água e de vento, e 3 dos
# demais. O respingo tira 3 dos slimes de água e de vento ao lado, nas oito
# direções. O especial atinge o tabuleiro inteiro, sem respingo, e o crítico
# de 25% dobra o dano. 212 slimes é o total mais perto de 60% para quem gasta
# os 8 especiais no tabuleiro cheio e depois limpa com o relâmpago (cerca de 63%).
# Níveis 90 a 99: caverna, com os slimes de joia amarela, azul, roxa e rosa.
# Eles têm 5 de vida, não têm elemento em vantagem e não respingam. A Anji
# tira 4, como nos outros slimes. O relâmpago tira 3. As armas do ciclo tiram
# 1. O crítico dobra esses valores. Os doze slimes entram juntos. 208 é o
# total mais perto de 60% para quem gasta os 8 especiais no tabuleiro cheio
# e depois escolhe, a cada toque, a Anji, o relâmpago ou a vantagem (cerca de
# 60%). Um slime a mais cai para cerca de 54%.
# Nível 100: chefe da caverna, o camaleão de joia. 25 ataques, 5 vidas e 8
# especiais. Fogo, água, terra e vento tiram 1. O relâmpago tira 3. Qualquer
# especial das heroínas tira 25. A Anji tira 4 no ataque e 20 no especial,
# como na tartaruga de gelo. O crítico de 25% dobra o especial. 30% dos
# ataques normais falham, inclusive o da Anji. 676 de vida deixa quem usa a
# Anji nos ataques e qualquer especial nas heroínas perto de 60% (59,84%).
# Níveis 101 a 110: vulcão, com todos os doze slimes disponíveis (25 ataques,
# 5 vidas e 8 especiais). 208 é o total mais perto de 60% de chance de vitória.
# Níveis 111 a 119: vulcão, com o slime de lava (13 slimes no total, 25 ataques,
# 5 vidas e 8 especiais). 208 slimes mantém cerca de 60% de chance de vitória.
# Nível 120: chefe do vulcão, o pássaro de fogo. 25 ataques, 5 vidas e 8
# especiais. Água e gelo tiram 5. Relâmpago tira 3. Terra e vento tiram 2.
# Fogo tira 0. O especial de água ou de gelo tira 25, e os demais especiais das
# heroínas tiram 10. A Anji tira 4 no ataque e 20 no especial. O crítico de 25%
# dobra o especial. 30% dos ataques normais falham, inclusive o da Anji.
# Com 781 de vida e críticos de 25%, quem usa água ou gelo fica perto de 60% (60,91%).
# Nível 121: chefe final do templo, a sacerdotiza Lifa. 25 ataques, 5 vidas e 8
# especiais. Qualquer elemento das heroínas tira 3 e qualquer especial delas
# tira 15. Para a Anji seguem suas regras de ataque (4 no golpe normal e 20 no
# especial). O crítico de 25% dobra ataques que acertam e especiais. Tanto ataques
# quanto especiais falham em 30% (Lifa defende com o elemento atual). Com 577 de
# vida, quem usa a Anji fica perto de 50% de chance de vitória (49,39%).
const BOSS_HEALTH: int = 491
const BOSS_MISS_PERCENT: int = 30
const BOSS_FIRE_DAMAGE: int = 5
const BOSS_NEUTRAL_DAMAGE: int = 3
const BOSS_SPECIAL_DAMAGE: int = 25
const CALIBRATED_SLIME_OFFSET: float = -6.236486
const CALIBRATED_SLIME_SLOPE: float = 1.260676

static func uses_savanna(level_id_to_check: int) -> bool:
	return level_id_to_check >= SAVANNA_FIRST_LEVEL and level_id_to_check <= SAVANNA_LAST_LEVEL

static func uses_forest(level_id_to_check: int) -> bool:
	return level_id_to_check >= FOREST_FIRST_LEVEL and level_id_to_check <= WOOD_BOSS_LEVEL

static func uses_waterfall(level_id_to_check: int) -> bool:
	return level_id_to_check >= WATERFALL_FIRST_LEVEL and level_id_to_check <= WATERFALL_LAST_LEVEL

static func uses_cave(level_id_to_check: int) -> bool:
	return level_id_to_check >= CAVE_FIRST_LEVEL and level_id_to_check <= CAVE_LAST_LEVEL

static func uses_vulcan(level_id_to_check: int) -> bool:
	return level_id_to_check >= VULCAN_FIRST_LEVEL and level_id_to_check <= FIRE_BOSS_LEVEL

static func uses_temple(level_id_to_check: int) -> bool:
	return level_id_to_check >= TEMPLE_FIRST_LEVEL

static func has_authored_file(level_id_to_load: int) -> bool:
	var path: String = "res://resources/levels/level_%02d.tres" % level_id_to_load
	return ResourceLoader.exists(path)

static func load_by_id(level_id_to_load: int) -> LevelConfig:
	if level_id_to_load < 1 or level_id_to_load > LEVEL_COUNT:
		return null
	var path: String = "res://resources/levels/level_%02d.tres" % level_id_to_load
	if ResourceLoader.exists(path):
		var saved: LevelConfig = load(path) as LevelConfig
		if saved != null:
			return saved
	return build_for_level(level_id_to_load)

static func build_for_level(level_id_to_load: int) -> LevelConfig:
	var config: LevelConfig = LevelConfig.new()
	config.level_id = level_id_to_load
	config.player_moves_allowed = _attacks_for(level_id_to_load)
	config.special_attacks = _specials_for(level_id_to_load)
	config.columns = BOARD_SIZE
	config.rows = BOARD_SIZE
	config.max_concurrent_slimes = BOARD_SIZE * BOARD_SIZE
	if _in_stone_band(level_id_to_load):
		var each: int = STONE_BAND_ELEMENT_SLIMES_25 if level_id_to_load >= 25 else STONE_BAND_ELEMENT_SLIMES
		config.fire_slimes_total = each if level_id_to_load >= 25 else STONE_BAND_FIRE_SLIMES
		config.water_slimes_total = each
		config.earth_slimes_total = each
		config.wind_slimes_total = STONE_BAND_WIND_SLIMES_25 if level_id_to_load >= 25 else each
		config.stone_slimes_total = STONE_BAND_STONE_SLIMES_25 if level_id_to_load >= 25 else STONE_BAND_STONE_SLIMES
		return config
	if _in_vegetable_band(level_id_to_load):
		var band_index: int = level_id_to_load - VEGETABLE_BAND_FIRST_LEVEL
		var band_counts: Array[int] = _split_five(VEGETABLE_BAND_TOTALS[band_index])
		config.fire_slimes_total = band_counts[0]
		config.water_slimes_total = band_counts[1]
		config.earth_slimes_total = band_counts[2]
		config.wind_slimes_total = band_counts[3]
		config.vegetable_slimes_total = band_counts[4]
		config.stone_slimes_total = 0
		return config
	if level_id_to_load == WIND_BOSS_LEVEL:
		config.fire_slimes_total = 0
		config.water_slimes_total = 0
		config.earth_slimes_total = 0
		config.wind_slimes_total = 0
		config.stone_slimes_total = 0
		config.vegetable_slimes_total = 0
		config.boss_health = WIND_BOSS_HEALTH
		config.boss_miss_percent = WIND_BOSS_MISS_PERCENT
		return config
	if _in_forest_band(level_id_to_load):
		var forest_index: int = level_id_to_load - FOREST_FIRST_LEVEL
		var forest_counts: Array[int] = _split_six(FOREST_BAND_TOTALS[forest_index])
		config.fire_slimes_total = forest_counts[0]
		config.water_slimes_total = forest_counts[1]
		config.earth_slimes_total = forest_counts[2]
		config.wind_slimes_total = forest_counts[3]
		config.stone_slimes_total = forest_counts[4]
		config.vegetable_slimes_total = forest_counts[5]
		return config
	if _in_wood_band(level_id_to_load):
		var wood_index: int = level_id_to_load - WOOD_BAND_FIRST_LEVEL
		var wood_counts: Array[int] = _split_seven(WOOD_BAND_TOTALS[wood_index])
		config.fire_slimes_total = wood_counts[0]
		config.water_slimes_total = wood_counts[1]
		config.earth_slimes_total = wood_counts[2]
		config.wind_slimes_total = wood_counts[3]
		config.stone_slimes_total = wood_counts[4]
		config.vegetable_slimes_total = wood_counts[5]
		config.wood_slimes_total = wood_counts[6]
		return config
	if level_id_to_load == WOOD_BOSS_LEVEL:
		config.fire_slimes_total = 0
		config.water_slimes_total = 0
		config.earth_slimes_total = 0
		config.wind_slimes_total = 0
		config.stone_slimes_total = 0
		config.vegetable_slimes_total = 0
		config.wood_slimes_total = 0
		config.boss_health = WOOD_BOSS_HEALTH
		config.boss_miss_percent = WOOD_BOSS_MISS_PERCENT
		return config
	if _in_waterfall_band(level_id_to_load):
		var waterfall_counts: Array[int] = _split_seven(WATERFALL_BAND_TOTAL)
		config.fire_slimes_total = waterfall_counts[0]
		config.water_slimes_total = waterfall_counts[1]
		config.earth_slimes_total = waterfall_counts[2]
		config.wind_slimes_total = waterfall_counts[3]
		config.stone_slimes_total = waterfall_counts[4]
		config.vegetable_slimes_total = waterfall_counts[5]
		config.wood_slimes_total = waterfall_counts[6]
		return config
	if _in_ice_band(level_id_to_load):
		var ice_counts: Array[int] = _split_eight(ICE_BAND_TOTAL)
		config.fire_slimes_total = ice_counts[0]
		config.water_slimes_total = ice_counts[1]
		config.earth_slimes_total = ice_counts[2]
		config.wind_slimes_total = ice_counts[3]
		config.stone_slimes_total = ice_counts[4]
		config.vegetable_slimes_total = ice_counts[5]
		config.wood_slimes_total = ice_counts[6]
		config.ice_slimes_total = ice_counts[7]
		return config
	if level_id_to_load == ICE_BOSS_LEVEL:
		config.fire_slimes_total = 0
		config.water_slimes_total = 0
		config.earth_slimes_total = 0
		config.wind_slimes_total = 0
		config.stone_slimes_total = 0
		config.vegetable_slimes_total = 0
		config.wood_slimes_total = 0
		config.ice_slimes_total = 0
		config.boss_health = ICE_BOSS_HEALTH
		config.boss_miss_percent = ICE_BOSS_MISS_PERCENT
		return config
	if uses_waterfall(level_id_to_load):
		return config
	if _in_cave_band(level_id_to_load):
		var cave_counts: Array[int] = _split_eight(CAVE_BAND_TOTAL)
		config.fire_slimes_total = cave_counts[0]
		config.water_slimes_total = cave_counts[1]
		config.earth_slimes_total = cave_counts[2]
		config.wind_slimes_total = cave_counts[3]
		config.stone_slimes_total = cave_counts[4]
		config.vegetable_slimes_total = cave_counts[5]
		config.wood_slimes_total = cave_counts[6]
		config.ice_slimes_total = cave_counts[7]
		return config
	if _in_gem_band(level_id_to_load):
		var gem_counts: Array[int] = _split_twelve(GEM_BAND_TOTAL)
		config.fire_slimes_total = gem_counts[0]
		config.water_slimes_total = gem_counts[1]
		config.earth_slimes_total = gem_counts[2]
		config.wind_slimes_total = gem_counts[3]
		config.stone_slimes_total = gem_counts[4]
		config.vegetable_slimes_total = gem_counts[5]
		config.wood_slimes_total = gem_counts[6]
		config.ice_slimes_total = gem_counts[7]
		config.yellow_gem_slimes_total = gem_counts[8]
		config.blue_gem_slimes_total = gem_counts[9]
		config.purple_gem_slimes_total = gem_counts[10]
		config.pink_gem_slimes_total = gem_counts[11]
		return config
	if level_id_to_load == GEM_BOSS_LEVEL:
		config.boss_health = GEM_BOSS_HEALTH
		config.boss_miss_percent = GEM_BOSS_MISS_PERCENT
		return config
	if uses_cave(level_id_to_load):
		return config
	if _in_vulcan_band(level_id_to_load):
		var vulcan_counts: Array[int] = _split_twelve(VULCAN_BAND_TOTAL)
		_assign_twelve_slimes(config, vulcan_counts)
		return config
	if level_id_to_load == FIRE_BOSS_LEVEL:
		config.boss_health = FIRE_BOSS_HEALTH
		config.boss_miss_percent = FIRE_BOSS_MISS_PERCENT
		return config
	if level_id_to_load == TEMPLE_BOSS_LEVEL or uses_temple(level_id_to_load):
		config.boss_health = TEMPLE_BOSS_HEALTH
		config.boss_miss_percent = TEMPLE_BOSS_MISS_PERCENT
		return config
	if _in_lava_band(level_id_to_load) or uses_vulcan(level_id_to_load):
		var lava_counts: Array[int] = _split_thirteen(LAVA_BAND_TOTAL)
		_assign_twelve_slimes(config, lava_counts)
		config.lava_slimes_total = lava_counts[12]
		return config
	if level_id_to_load == EARTH_SPECIAL_LEVEL:
		config.fire_slimes_total = EARTH_LEVEL_ELEMENT_SLIMES
		config.water_slimes_total = EARTH_LEVEL_ELEMENT_SLIMES
		config.earth_slimes_total = EARTH_LEVEL_ELEMENT_SLIMES
		config.wind_slimes_total = EARTH_LEVEL_WIND_SLIMES
		config.stone_slimes_total = EARTH_LEVEL_STONE_SLIMES
		return config
	var counts: Array[int] = _slime_counts_for(level_id_to_load, config.player_moves_allowed)
	config.fire_slimes_total = counts[0]
	config.water_slimes_total = counts[1]
	config.earth_slimes_total = counts[2]
	config.wind_slimes_total = counts[3]
	config.stone_slimes_total = 0
	config.vegetable_slimes_total = 0
	return config

static func _in_stone_band(level_id_to_load: int) -> bool:
	return level_id_to_load >= STONE_BAND_FIRST_LEVEL and level_id_to_load <= STONE_BAND_LAST_LEVEL

static func _in_vegetable_band(level_id_to_load: int) -> bool:
	return level_id_to_load >= VEGETABLE_BAND_FIRST_LEVEL and level_id_to_load <= VEGETABLE_BAND_LAST_LEVEL

static func _in_forest_band(level_id_to_load: int) -> bool:
	return level_id_to_load >= FOREST_FIRST_LEVEL and level_id_to_load <= FOREST_LAST_LEVEL

static func _in_wood_band(level_id_to_load: int) -> bool:
	return level_id_to_load >= WOOD_BAND_FIRST_LEVEL and level_id_to_load <= WOOD_BAND_LAST_LEVEL

static func _in_waterfall_band(level_id_to_load: int) -> bool:
	return level_id_to_load >= WATERFALL_FIRST_LEVEL and level_id_to_load <= WATERFALL_BAND_LAST_LEVEL

static func _in_ice_band(level_id_to_load: int) -> bool:
	return level_id_to_load >= ICE_BAND_FIRST_LEVEL and level_id_to_load <= ICE_BAND_LAST_LEVEL

static func _in_cave_band(level_id_to_load: int) -> bool:
	return level_id_to_load >= CAVE_FIRST_LEVEL and level_id_to_load <= CAVE_BAND_LAST_LEVEL

static func _in_gem_band(level_id_to_load: int) -> bool:
	return level_id_to_load >= GEM_BAND_FIRST_LEVEL and level_id_to_load <= GEM_BAND_LAST_LEVEL

static func _in_vulcan_band(level_id_to_load: int) -> bool:
	return level_id_to_load >= VULCAN_FIRST_LEVEL and level_id_to_load <= VULCAN_LAST_LEVEL

static func _in_lava_band(level_id_to_load: int) -> bool:
	return level_id_to_load >= LAVA_BAND_FIRST_LEVEL and level_id_to_load <= LAVA_BAND_LAST_LEVEL

static func _split_thirteen(total: int) -> Array[int]:
	return _split_even(total, 13)

static func _split_even(total: int, buckets: int) -> Array[int]:
	var counts: Array[int] = []
	counts.resize(buckets)
	var base_count: int = int(float(total) / float(buckets))
	var extra: int = total % buckets
	for index: int in range(buckets):
		var bonus: int = 1 if index < extra else 0
		counts[index] = base_count + bonus
	return counts

static func _assign_twelve_slimes(config: LevelConfig, counts: Array[int]) -> void:
	config.fire_slimes_total = counts[0]
	config.water_slimes_total = counts[1]
	config.earth_slimes_total = counts[2]
	config.wind_slimes_total = counts[3]
	config.stone_slimes_total = counts[4]
	config.vegetable_slimes_total = counts[5]
	config.wood_slimes_total = counts[6]
	config.ice_slimes_total = counts[7]
	config.yellow_gem_slimes_total = counts[8]
	config.blue_gem_slimes_total = counts[9]
	config.purple_gem_slimes_total = counts[10]
	config.pink_gem_slimes_total = counts[11]

static func _attacks_for(level_id_to_load: int) -> int:
	if level_id_to_load >= PLATEAU_FIRST_LEVEL and level_id_to_load <= PLATEAU_LAST_LEVEL:
		return PLATEAU_ATTACKS
	if _in_stone_band(level_id_to_load) or level_id_to_load == EARTH_SPECIAL_LEVEL:
		return PLATEAU_ATTACKS
	if level_id_to_load >= FOREST_FIRST_LEVEL and level_id_to_load <= WOOD_BAND_LAST_LEVEL:
		if level_id_to_load <= 45:
			return 20
		if level_id_to_load <= 50:
			return 21
		if level_id_to_load <= 55:
			return 22
		return 23
	if level_id_to_load == WOOD_BOSS_LEVEL:
		return WOOD_BOSS_ATTACKS
	if _in_waterfall_band(level_id_to_load) or _in_ice_band(level_id_to_load):
		return WATERFALL_BAND_ATTACKS
	if level_id_to_load == ICE_BOSS_LEVEL:
		return ICE_BOSS_ATTACKS
	if uses_temple(level_id_to_load) or uses_vulcan(level_id_to_load):
		return VULCAN_BAND_ATTACKS
	if uses_cave(level_id_to_load):
		return ICE_BOSS_ATTACKS
	if uses_waterfall(level_id_to_load):
		return WOOD_BOSS_ATTACKS
	var step: int = level_id_to_load - 1
	var extra_attack: int = 1 if level_id_to_load >= 2 else 0
	var attacks: int = BASE_ATTACKS + step + extra_attack
	if level_id_to_load <= WIND_BOSS_LEVEL:
		return mini(attacks, PLATEAU_ATTACKS)
	return attacks

static func _specials_for(level_id_to_load: int) -> int:
	if level_id_to_load >= WIND_SPECIAL_LEVEL:
		return SPECIAL_ATTACKS_FROM_LEVEL_41
	if level_id_to_load >= EARTH_SPECIAL_LEVEL:
		return SPECIAL_ATTACKS_FROM_LEVEL_30
	if level_id_to_load >= SAVANNA_FIRST_LEVEL:
		return SPECIAL_ATTACKS_FROM_LEVEL_21
	if level_id_to_load >= 10:
		return SPECIAL_ATTACKS_FROM_LEVEL_10
	return 0

static func _slime_counts_for(level_id_to_load: int, attacks: int) -> Array[int]:
	if level_id_to_load >= 1 and level_id_to_load <= AUTHORED_LEVELS:
		return _split_slimes(AUTHORED_SLIME_TOTALS[level_id_to_load - 1])
	var lives: int = 3 if level_id_to_load <= 5 else 5
	var main_loop: MainLoop = Engine.get_main_loop()
	if main_loop is SceneTree:
		var store: Node = (main_loop as SceneTree).root.get_node_or_null("ProgressStore")
		if store != null and store.has_method(&"lives_cap_for"):
			lives = int(store.call(&"lives_cap_for", level_id_to_load))
	var budget: int = attacks * maxi(1, lives)
	var total: int = int(round(CALIBRATED_SLIME_OFFSET + CALIBRATED_SLIME_SLOPE * float(budget)))
	return _split_slimes(maxi(4, total))

static func _split_twelve(total: int) -> Array[int]:
	var counts: Array[int] = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
	var base_count: int = int(float(total) / 12.0)
	var extra: int = total % 12
	for index: int in range(12):
		var bonus: int = 1 if index < extra else 0
		counts[index] = base_count + bonus
	return counts

static func _split_eight(total: int) -> Array[int]:
	var counts: Array[int] = [0, 0, 0, 0, 0, 0, 0, 0]
	var base_count: int = int(float(total) / 8.0)
	var extra: int = total % 8
	for index: int in range(8):
		var bonus: int = 1 if index < extra else 0
		counts[index] = base_count + bonus
	return counts

static func _split_seven(total: int) -> Array[int]:
	var counts: Array[int] = [0, 0, 0, 0, 0, 0, 0]
	var base_count: int = int(float(total) / 7.0)
	var extra: int = total % 7
	for index: int in range(7):
		var bonus: int = 1 if index < extra else 0
		counts[index] = base_count + bonus
	return counts

static func _split_six(total: int) -> Array[int]:
	var counts: Array[int] = [0, 0, 0, 0, 0, 0]
	var base_count: int = int(float(total) / 6.0)
	var extra: int = total % 6
	for index: int in range(6):
		var bonus: int = 1 if index < extra else 0
		counts[index] = base_count + bonus
	return counts

static func _split_five(total: int) -> Array[int]:
	var counts: Array[int] = [0, 0, 0, 0, 0]
	var base_count: int = int(float(total) / 5.0)
	var extra: int = total % 5
	for index: int in range(5):
		var bonus: int = 1 if index < extra else 0
		counts[index] = base_count + bonus
	return counts

static func _split_slimes(total: int) -> Array[int]:
	var counts: Array[int] = [0, 0, 0, 0]
	var base_count: int = int(float(total) / 4.0)
	var extra: int = total % 4
	for index: int in range(4):
		var bonus: int = 1 if index < extra else 0
		counts[index] = base_count + bonus
	return counts
