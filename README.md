# Chroma Blade — Godot 4.7 Sample Project

Minimal playable **Godot 4.7** technical sample accompanying the Medium article about building **Chroma Blade** with Godot, data-driven combat rules, strict static typing in GDScript, and AI Agents / Rules.

## Why This Sample Is Stripped Down

The full release spans 121 levels, 7 biomes, 7 bosses, multiple heroes, bonus systems, and 14 languages. To keep this public repository focused on **code architecture, Godot engineering patterns, and Agent rules/skills** rather than commercial game assets or licensed audio, this sample includes only:

- **AI Agent Rules, Plugins & Skills (`.agents/`):**
  - `.agents/rules/godot-pixel-puzzle.md` — strict GDScript typing, pixel-art settings, and decoupled architecture standards
  - `.agents/rules/diretor-artedchroma-blade.md` — visual art direction specs
  - `.agents/skills/` & `.agents/plugins/` — QA, release, and web showcase workflows
- **English localization (`en`)** compiled from `config/ui.csv`
- **Opening Title Screen** (`scenes/start_screen.tscn`) — no bonus wheel or world map
- **Stage 1 (`resources/levels/level_01.tres`)** set on the Beach with **Elaine** (dialogue) and **Alana** (combat)
- **Fire Gem & Fire Attack** against **5 Earth Slimes**
- **Victory Trophy celebration** (`scripts/victory_celebration.gd`) when all 5 slimes are cleared, returning cleanly to the opening screen
- **Sound Effects only (`audio/*.wav`):** background music tracks created by a third-party composer are intentionally omitted from redistribution (`scripts/music.gd` keeps the audio bus routing ready without external `.mpeg` tracks).

## Architecture Highlights

- **Pure Domain Layer (no scene-tree nodes):**
  - `scripts/element_kind.gd` — immutable elemental IDs and name mappings
  - `scripts/combat_rules.gd` — loads `config/combat.cfg` (`[matchup]`, `[damage]`, `[points]`, `[health]`, `[attack]`, `[special]`)
  - `scripts/grid_state.gd` — pure grid simulation emitting signals (`layout_changed`, `slime_added`, `slime_removed`, `slime_moved`)
  - `scripts/level_config.gd` — typed `Resource` class for stage definitions (`resources/levels/level_01.tres`)
- **Presentation Layer:**
  - `scripts/board_view.gd`, `scripts/slime.gd`, `scripts/beach_screen.gd`, `scripts/damage_floater.gd`, `scripts/spirit_dialogue.gd`, `scripts/elaine_sprite.gd`, `scripts/victory_celebration.gd`, `scripts/audio_menu.gd`
- **Pixel Art & Static Typing Rules (`project.godot`):**
  - `360×640` portrait viewport (`720×1280` window override) with `scale_mode="fractional"`, `Nearest` texture filtering (`default_texture_filter=0`), pixel snapping enabled, and strict explicit GDScript typing everywhere.

## Running Locally

1. Open the folder in **Godot 4.7+** (GL Compatibility renderer).
2. Run headless import & scene validation from the terminal:

```bash
godot --headless --import --path . --quit
godot --headless --path . --scene res://scenes/beach_screen.tscn --quit
```

3. Press **Play (`F5`)** to run from the title screen through the opening dialogue, Fire vs. Earth Slime combat, and the Victory Trophy screen.
