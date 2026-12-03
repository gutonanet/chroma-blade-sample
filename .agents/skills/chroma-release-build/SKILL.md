---
name: chroma-release-build
description: Prepare and build a Chroma Blade release for Android/Google Play (compile config/ui.csv translations, verify export_presets.cfg, bump version/code and version/name, write multi-locale Google Play release notes, create git commit/tag, and export Android APK and AAB). Use when preparing a new release, bumping version, updating store release notes, or building .apk/.aab artifacts.
---

# Chroma Blade — Android & Google Play Release Workflow

Use este checklist para preparar e gerar builds Android (`.apk` e `.aab`) com segurança e consistência.

## Binário Godot

- Caminho local padrão: `/home/augustojlemes/.local/share/godot/Godot_v4.7.2-stable_linux.x86_64` (referenciado abaixo como `godot`).

## 1. Traduções e Assets (`config/ui.csv`)

1. Garanta que novas chaves em `config/ui.csv` preencham **todos os 14 idiomas suportados** (`LocaleManager.SUPPORTED_OPTIONS`):
   `ja`, `en`, `ko`, `pt_BR`, `es_MX`, `th`, `vi`, `fil`, `id`, `hi`, `es`, `es_ES`, `fr`, `pt_PT`.
2. Reimporte para recompilar os arquivos `.translation` em headless:
   ```bash
   godot --headless --import --path . --quit
   ```
3. Valide a cena principal em headless:
   ```bash
   godot --headless --path . --scene res://scenes/beach_screen.tscn --quit
   ```

## 2. Configuração de Exportação (`export_presets.cfg`)

1. Preserve `include_filter="*.cfg,*.mpeg"` nos presets Android para garantir inclusão de `config/combat.cfg` e trilhas `.mpeg`.
2. Atualize `version/code` (inteiro crescente para Google Play) e `version/name` (`"X.Y.Z"`) nos **dois** presets:
   - Preset `0`: `"Android"` (`build/chroma-blade.apk`)
   - Preset `1`: `"Android Play Store"` (`build/chroma-blade.aab`)

## 3. Notas de Versão da Google Play

Crie `release_notes_v<X.Y.Z>_google_play.txt` na raiz contendo as 13 tags suportadas pela Play Store:
`<pt-BR>`, `<pt-PT>`, `<en-US>`, `<es-419>`, `<es-ES>`, `<fr-FR>`, `<ja-JP>`, `<ko-KR>`, `<th>`, `<vi>`, `<fil>`, `<id>`, `<hi-IN>`.

## 4. Commit, Tag e Exportação (Somente Quando Solicitado)

1. Execute primeiro o QA automatizado relevante (veja a skill `chroma-playtest-qa`).
2. Revise `git status` e `git diff` para confirmar que apenas os arquivos da release serão commitados.
3. Crie o commit e a tag anotada (`vX.Y.Z`) e envie ao remoto se solicitado.
4. Gere os artefatos de release:
   ```bash
   godot --headless --path . --export-release "Android Play Store" build/chroma-blade.aab
   ```
   E, quando necessário gerar APK direto:
   ```bash
   godot --headless --path . --export-release "Android" build/chroma-blade.apk
   ```
5. Confirme a existência e tamanho dos arquivos em `build/chroma-blade.aab` (e/ou `build/chroma-blade.apk`).
