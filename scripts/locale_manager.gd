extends Node

const DEFAULT_LOCALE: String = "en"

var current_locale: String = DEFAULT_LOCALE

func _ready() -> void:
	apply_locale(DEFAULT_LOCALE)

func apply_locale(locale_code: String) -> void:
	var resolved: String = DEFAULT_LOCALE if locale_code.strip_edges().is_empty() else DEFAULT_LOCALE
	current_locale = resolved
	TranslationServer.set_locale(resolved)
