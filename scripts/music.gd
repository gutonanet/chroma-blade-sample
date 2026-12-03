extends Node

const SETTINGS_PATH: String = "user://sample_audio_settings.cfg"
const MUSIC_BUS_NAME: StringName = &"Music"
const SFX_BUS_NAME: StringName = &"SFX"
const MUSIC_VOLUME_DB: float = -8.0
const MUTED_VOLUME_DB: float = -80.0

signal settings_changed

var music_enabled: bool = true
var sfx_enabled: bool = true

var _player: AudioStreamPlayer

func _ready() -> void:
	_load_settings()
	_ensure_bus(MUSIC_BUS_NAME)
	_ensure_bus(SFX_BUS_NAME)
	_player = AudioStreamPlayer.new()
	_player.bus = MUSIC_BUS_NAME
	_player.volume_db = MUSIC_VOLUME_DB
	add_child(_player)
	_apply_music_state()
	_apply_sfx_state()

func sfx_bus() -> StringName:
	_ensure_bus(SFX_BUS_NAME)
	return SFX_BUS_NAME

func toggle_music() -> bool:
	set_music_enabled(not music_enabled)
	return music_enabled

func toggle_sfx() -> bool:
	set_sfx_enabled(not sfx_enabled)
	return sfx_enabled

func set_music_enabled(enabled: bool) -> void:
	if music_enabled == enabled:
		return
	music_enabled = enabled
	_apply_music_state()
	_save_settings()
	settings_changed.emit()

func set_sfx_enabled(enabled: bool) -> void:
	if sfx_enabled == enabled:
		return
	sfx_enabled = enabled
	_apply_sfx_state()
	_save_settings()
	settings_changed.emit()

func play_for_level(_level_id: int) -> void:
	play_beach()

func play_theme() -> void:
	# Third-party music tracks are omitted from this public sample repository.
	pass

func play_beach() -> void:
	# Third-party music tracks are omitted from this public sample repository.
	pass

func _ensure_bus(bus_name: StringName) -> int:
	var idx: int = AudioServer.get_bus_index(bus_name)
	if idx >= 0:
		return idx
	AudioServer.add_bus(AudioServer.get_bus_count())
	idx = AudioServer.get_bus_count() - 1
	AudioServer.set_bus_name(idx, bus_name)
	AudioServer.set_bus_send(idx, &"Master")
	return idx

func _apply_music_state() -> void:
	var idx: int = _ensure_bus(MUSIC_BUS_NAME)
	AudioServer.set_bus_mute(idx, not music_enabled)
	AudioServer.set_bus_volume_db(idx, 0.0 if music_enabled else MUTED_VOLUME_DB)

func _apply_sfx_state() -> void:
	var idx: int = _ensure_bus(SFX_BUS_NAME)
	AudioServer.set_bus_mute(idx, not sfx_enabled)
	AudioServer.set_bus_volume_db(idx, 0.0 if sfx_enabled else MUTED_VOLUME_DB)

func _load_settings() -> void:
	var config: ConfigFile = ConfigFile.new()
	if config.load(SETTINGS_PATH) != OK:
		return
	music_enabled = bool(config.get_value("audio", "music_enabled", true))
	sfx_enabled = bool(config.get_value("audio", "sfx_enabled", true))

func _save_settings() -> void:
	var config: ConfigFile = ConfigFile.new()
	config.set_value("audio", "music_enabled", music_enabled)
	config.set_value("audio", "sfx_enabled", sfx_enabled)
	config.save(SETTINGS_PATH)
