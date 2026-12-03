class_name ElementKind
extends RefCounted

enum Id {
	NONE = 0,
	FIRE = 1,
	WATER = 2,
	EARTH = 3,
	WIND = 4,
	STONE = 5,
	VEGETABLE = 6,
	WOOD = 7,
	ICE = 8,
	LIGHTNING = 9,
	YELLOW_GEM = 10,
	BLUE_GEM = 11,
	PURPLE_GEM = 12,
	PINK_GEM = 13,
	LAVA = 14,
}

static func from_name(element_name: StringName) -> ElementKind.Id:
	match element_name:
		&"fire":
			return Id.FIRE
		&"water":
			return Id.WATER
		&"earth":
			return Id.EARTH
		&"wind":
			return Id.WIND
		&"stone":
			return Id.STONE
		&"vegetable":
			return Id.VEGETABLE
		&"wood":
			return Id.WOOD
		&"ice":
			return Id.ICE
		&"lightning":
			return Id.LIGHTNING
		&"yellow_gem":
			return Id.YELLOW_GEM
		&"blue_gem":
			return Id.BLUE_GEM
		&"purple_gem":
			return Id.PURPLE_GEM
		&"pink_gem":
			return Id.PINK_GEM
		&"lava":
			return Id.LAVA
		_:
			return Id.NONE

static func name_of(element: ElementKind.Id) -> StringName:
	match element:
		Id.FIRE:
			return &"fire"
		Id.WATER:
			return &"water"
		Id.EARTH:
			return &"earth"
		Id.WIND:
			return &"wind"
		Id.STONE:
			return &"stone"
		Id.VEGETABLE:
			return &"vegetable"
		Id.WOOD:
			return &"wood"
		Id.ICE:
			return &"ice"
		Id.LIGHTNING:
			return &"lightning"
		Id.YELLOW_GEM:
			return &"yellow_gem"
		Id.BLUE_GEM:
			return &"blue_gem"
		Id.PURPLE_GEM:
			return &"purple_gem"
		Id.PINK_GEM:
			return &"pink_gem"
		Id.LAVA:
			return &"lava"
		_:
			return &""
