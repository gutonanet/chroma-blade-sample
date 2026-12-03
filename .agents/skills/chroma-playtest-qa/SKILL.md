---
name: chroma-playtest-qa
description: Execute headless Godot validation and automated Playwright/PlaytestRunner QA runs in Chroma Blade (full campaign, dialogues-only transitions/bosses/ending, multi-locale text screens, roulette, and visual inspection of HTML screenshot reports). Use when testing levels, dialogues, tutorials, UI changes, translations, or before a release build.
---

# Chroma Blade — Playtest & QA Workflow

Use this skill to validate GDScript/scenes and run automated visual/functional QA with `scripts/playtest_runner.gd` (`Playtest` autoload).

## Binário Godot

- Caminho local padrão: `/home/augustojlemes/.local/share/godot/Godot_v4.7.2-stable_linux.x86_64` (referenciado abaixo como `godot`).

## 1. Validação Rápida Headless

Execute antes de considerar qualquer alteração pronta:

1. Se `config/ui.csv` ou assets PNG/áudio foram alterados, reimporte os recursos em headless:
   ```bash
   godot --headless --import --path . --quit
   ```
2. Valide carregamento de cena e ausência de erros de parse/tipagem:
   ```bash
   godot --headless --path . --scene res://scenes/beach_screen.tscn --quit
   ```

## 2. Modos de Execução do `PlaytestRunner`

Os argumentos do playtest devem ser passados após `--` para o binário Godot:

```bash
godot --path . -- --autoplay [flags]
```

### Flags suportadas (`scripts/playtest_runner.gd`)

- `--autoplay`: ativa a execução automatizada pelo autoload `Playtest`.
- `--fresh`: limpa estado salvo (`ProgressStore`) para iniciar do zero.
- `--locale=<código>` (aliases `--lang=`, `--language=`): força idioma (`ja`, `en`, `ko`, `pt_BR`, `es_MX`, `th`, `vi`, `fil`, `id`, `hi`, `es`, `es_ES`, `fr`, `pt_PT`).
- `--prompt-language`: abre o fluxo passando pela tela de seleção de idioma (`scenes/language_screen.tscn`).
- `--test-roulette`: exercita o fluxo da Roleta de Bônus (`scenes/bonus_wheel_screen.tscn`).
- `--speed=<0.5..5.0>`: ajusta multiplicador de velocidade (use `1.0` para ritmo normal e maior valor para bateria longa).
- `--pace=<mínimo 0.08>`: intervalo base entre ações automatizadas.
- `--levels=<lista separada por vírgula>`: executa somente os níveis informados (`1..121`).
- `--start-level=<n>` / `--max-level=<n>`: define intervalo contínuo de fases.
- `--dialogues-only`: percorre apenas diálogos, tutoriais, recompensas de joia e encerramento sem jogar o tabuleiro completo.
- `--text-screens`: captura telas de texto/UI.
- `--all-languages` / `--all-locales`: itera por todos os idiomas suportados.
- `--text-all-languages`: valida telas de texto em todos os idiomas suportados.
- `--report-dir=<caminho>`: define diretório de saída do relatório (padrão: `report/<YYYY-MM-DD_HH-MM-SS>/`).

## 3. Perfis Recomendados de QA

### A. Diálogos, Transições, Chefes e Final (ex.: validação em Português)
Cobre abertura (`1`), tutorial de cura/estratégia (`10`), desbloqueios/transições (`21`, `30`, `41`, `61`, `81`, `101`), todos os chefes (`20`, `40`, `60`, `80`, `100`, `120`) e chefe final + encerramento do Templo (`121`):

```bash
godot --path . -- --autoplay --fresh --locale=pt_BR --dialogues-only --levels=1,10,20,21,30,40,41,60,61,80,81,100,101,120,121
```

### B. Teste de UI, Idioma Inicial e Roleta
```bash
godot --path . -- --autoplay --fresh --prompt-language --test-roulette --locale=pt_BR --levels=1
```

### C. Regressão de Textos em Todos os Idiomas
```bash
godot --path . -- --autoplay --fresh --text-screens --text-all-languages
```

## 4. Inspeção do Relatório e Critérios de Aceite

1. Cada execução gera `report/<YYYY-MM-DD_HH-MM-SS>/index.html` com miniaturas em `shots/*.png`.
2. Verifique os logs do Godot sem erros de script, nulos ou fallback quebrado.
3. Inspecione visualmente as capturas críticas (`shots/*.png`) para confirmar:
   - Heroínas retornam para a pose/arma de ataque padrão (`ELEMENT_FIRE`) imediatamente após o término de qualquer diálogo.
   - Tutoriais (`CombatTutorial`) exibem as joias correspondentes à evolução da fase atual e na ordem da barra de status (ex.: `[Raio]` nos níveis 81–100 e `[Raio, Gelo]` nos níveis 101–121).
   - Caixa de diálogo (`SpiritDialogue`) mantém interior natural da placa de pedra e apenas a plaqueta de nome escura, com fonte legível em pixel art.
   - Roleta, menu de áudio e HUD permanecem alinhados em `360×640` com `Snap to Pixel`.
