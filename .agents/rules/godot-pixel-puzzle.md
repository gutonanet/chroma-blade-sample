---
trigger: always_on
description: Regras de arquitetura, combate, pixel art e GDScript para o Chroma Blade (Godot 4.7).
---

# Contexto do Jogo (Chroma Blade)
- **Gênero:** Puzzle de combate mobile 2D em retrato (`360×640`, override `720×1280`), campanha jogável dos níveis `1` ao `121` (`LevelConfig.LEVEL_COUNT = 150`, com `level_01.tres` a `level_121.tres` em `resources/levels/`).
- **Tabuleiro (`GridState`):** matriz 5×5 na campanha (`MAX_CELLS = 128` como teto interno) com reserva de slimes (`_pool`). Quando um slime morre, o espaço é reposto no mesmo lugar (`_replace_in_place`) a partir da reserva até zerar tabuleiro e reserva.
- **Ciclo Elemental (`config/combat.cfg` e `CombatRules`):**
  - Slimes básicos têm `5` HP: **Fogo (`FIRE`)**, **Água (`WATER`)**, **Terra (`EARTH`)**, **Vento (`WIND`)**.
  - Ciclo de vantagem: **Fogo → Terra → Vento → Água → Fogo**.
    - Vantagem: `5` de dano e `5` pontos, além de respingo (`splash = 3`) nos 8 vizinhos (inclusive diagonais) do mesmo elemento.
    - Neutro: `3` de dano e `3` pontos (também `3` nos chefes elementais com dano neutro).
    - Desvantagem (mesmo elemento): `0` de dano e `0` pontos.
- **Slimes fora do ciclo, Arma extra e Aliada (`ElementKind.Id`):**
  - **Nunca renumere** os IDs de `ElementKind.Id` (`0..14`).
  - Slimes fora do ciclo (sem respingo): **Pedra (`STONE`, 5 HP)**, **Lava (`LAVA`, 5 HP; vento/água tiram 3, fogo/terra tiram 1)**, **Vegetal (`VEGETABLE`, 1 HP)**, **Madeira (`WOOD`, 5 HP)**, **Gelo (`ICE`, 5 HP)** e **Joias (`YELLOW_GEM`, `BLUE_GEM`, `PURPLE_GEM`, `PINK_GEM`, 5 HP)**.
  - **Relâmpago (`LIGHTNING`, nível 81+) e Joia de Gelo (`ICE` como arma, nível 101+):** armas extras fora do ciclo para Lara e Alana; Relâmpago causa `5` em água/vento (respingo `3` em água/vento) e `3` nos demais; Gelo causa `5` em fogo/terra (respingo `3` em fogo/terra) e `3` nos demais (nunca `0`).
  - **Anji (níveis 61–121):** espírito da luz aliado sem elemento; ataque normal causa `4` (`8` no crítico) em qualquer slime/joia; especial causa `4` (`8` no crítico) em todos os slimes visíveis, ou `20` (`40` no crítico) em chefes compatíveis.
  - **Críticos, Especiais e Chefes:** tanto o ataque normal (`[attack] critical=25`, preparado via `GridState.prepare_attack()`) quanto o especial (`[special] critical=25`, preparado via `GridState.prepare_special()`) têm `25%` de chance randômica de dobrar o dano (`2×`). **O crítico do ataque normal não entra no cálculo da probabilidade de terminar o nível em `LevelConfig`.** Segurar a heroína por 2s dispara especial em todos os slimes visíveis (sem respingo). Chefes nos níveis `20` (Terra, 491 HP), `40` (Vento, 606 HP), `60` (Madeira, 536 HP), `80` (Gelo, 671 HP), `100` (Camaleão, 676 HP), `120` (Pássaro de Fogo, 781 HP) e `121` (Lifa, 577 HP; `30%` de erro em ataques normais e especiais; ao vencer, executa `TempleEnding`), com `30%` de erro em ataques normais nos chefes anteriores.

# Configurações de Pixel Art (Godot 4.7)
- **Renderer e Texturas:** `gl_compatibility`, `Default Texture Filter = Nearest` (`default_texture_filter=0`), `import_etc2_astc=true`. Não aplique anti-aliasing em sprites nem fontes (`default_font_antialiasing=0`, `default_font_hinting=0`).
- **Resolução e Escala:** viewport base `360×640` (janela `720×1280`), orientação retrato (`1`), `Display > Window > Stretch` em `viewport` + aspecto `keep` + escala fracionária (`fractional`).
- **Posicionamento e Animações:** `snap_2d_transforms_to_pixel=true`, `snap_2d_vertices_to_pixel=true`, `snap_controls_to_pixels=true`. Animações por troca discreta de frames (sem interpolação suave entre quadros).

# Padrões de Código e GDScript
- **Tipagem Estática Obrigatória:** tipagem forte explícita em TODAS as variáveis, parâmetros e retornos de função (ex.: `var damage: int = 5`, `func play_for_level(level_id: int) -> void:`).
- **Arquitetura Desacoplada (Domain vs Presentation):**
  - **Domínio puro (sem nós visuais):** `GridState` (`scripts/grid_state.gd`), `CombatRules` (`scripts/combat_rules.gd`), `ElementKind` (`scripts/element_kind.gd`), `LevelConfig` (`scripts/level_config.gd`). `GridState` emite `slime_added`, `slime_removed`, `slime_moved` e `boss_health_changed`.
  - **Apresentação:** `scenes/language_screen.tscn` (`language_screen.gd`, cena inicial em `project.godot`), `scenes/start_screen.tscn` (`start_screen.gd`, trava inicial de `3s` mantendo a logo estática via `modulate.a`), `scenes/bonus_wheel_screen.tscn` (`bonus_wheel_screen.gd`, roleta bônus 12h / `--test-roulette`), `scenes/map_screen.tscn` (`map_screen.gd` + `shaders/iris_close.gdshader`), `scenes/beach_screen.tscn` (`beach_screen.gd`), `scenes/board_view.tscn` (`board_view.gd`), `scenes/slime.tscn` (`slime.gd`), scripts de chefes (`earth_boss.gd`, `wind_boss.gd`, `wood_boss.gd`, `ice_boss.gd`, `gem_boss.gd`, `fire_boss.gd`, `dark_elf_boss.gd`) e fluxos de UI (`spirit_dialogue.gd`, `elaine_sprite.gd`, `combat_tutorial.gd`, `damage_floater.gd`, `victory_celebration.gd`, `temple_ending.gd`, `audio_menu.gd`).
  - **Poses e Tutoriais:** `ProgressStore.lara_element` e `alana_element` iniciam em `ELEMENT_FIRE` e `_pose_texture()` sempre resolve para pose de ataque após qualquer diálogo. `CombatTutorial` cobre níveis `1`, `10`, `21`, `30`, `41`, `81` e `101` com coach visual na Fase 1 e Fase 10, sem timers bloqueantes de derrota (`ui.tap_retry`).
- **Autoloads Reais (`project.godot`):**
  - `ProgressStore` (`scripts/progress_store.gd`): persistência em `user://player_progress.cfg` (ou `user://autoplay_progress.cfg` em `--autoplay`), seção `[progress]`, vidas (`EARLY_STAGE_LIVES = 3` até nível 5; `MAX_LIVES = 5` no nível 6+), retry imediato sem espera, reset de contadores de partida (`lives`, `attacks`, `special_attacks`) ao valor inicial da fase na reabertura do app (`_ready()`, variando apenas pelo bônus da roleta `12h`), armas por heroína, intros vistas e trava da Demo Web (`DEMO_MAX_LEVEL = 20` quando `OS.has_feature("demo_20")`).
  - `LocaleManager` (`scripts/locale_manager.gd`): 14 idiomas suportados (`ja, en, ko, pt_BR, es_MX, th, vi, fil, id, hi, es, es_ES, fr, pt_PT`, fallback `pt_BR`), seleção persistida em `user://language_settings.cfg` e override CLI (`--locale=`, `--prompt-language`).
  - `Music` (`scripts/music.gd`): trilha contínua via `play_theme()` na abertura (`music_theme.mpeg`) e `play_for_level(level_id)` por bioma (`music_beach.mpeg`, `music_savana.mpeg`, `music_forest.mpeg`, `music_waterfall.mpeg`, `music_cave.mpeg`, `Music_vulcan.mpeg`, `music_temple.mpeg`), gerencia os buses `&"Music"` e `&"SFX"` (`sfx_bus()`, `toggle_music()`, `toggle_sfx()`) e salva em `user://audio_settings.cfg`.
  - `Playtest` (`scripts/playtest_runner.gd`): automação CLI (`--autoplay`, `--fresh`, `--speed=`, `--pace=`, `--levels=`, `--dialogues-only`, `--text-screens`, `--prompt-language`, `--test-roulette`) com relatório HTML em `report/<timestamp>/index.html`.
- **Localização e Configs:** textos em `config/ui.csv` (14 idiomas + chave) compilados em `.translation` via `godot --headless --import --path . --quit`; regras de combate em `config/combat.cfg`.

# Regras de Implementação e Build
- Scripts de entidades elementares devem herdar de `ElementEntity` (`scripts/element_entity.gd`).
- Ao mexer em fases, áudio ou configs carregados via `FileAccess`/`ConfigFile`, mantenha `include_filter="*.cfg,*.mpeg"` em `export_presets.cfg` para os exports Android (`build/chroma-blade.apk` e `"Android Play Store"` -> `build/chroma-blade.aab`).
- Para UI, prefira contêineres nativos (`VBoxContainer`, `HBoxContainer`, `GridContainer`, `MarginContainer`) ou ancoragem compatível com `360×640` em pixel-snap (`fractional` stretch).
- Antes de concluir alterações em código/cenas, valide com Godot 4.7.2 headless (`godot --headless --path . --scene res://scenes/beach_screen.tscn --quit`).
