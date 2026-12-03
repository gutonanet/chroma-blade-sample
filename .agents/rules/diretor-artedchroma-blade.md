---
trigger: always_on
description: Diretrizes visuais, personagens, inimigos, biomas e organização de assets em pixel art de Chroma Blade.
---

# GUIA DE DIRETRIZES VISUAIS — CHROMA BLADE

## ESPECIFICAÇÕES VISUAIS OBRIGATÓRIAS
- **Estilo:** Pixel Art 16-bits clássico (estilo SNES/Arcade), sem anti-aliasing, com contornos bem definidos e paleta vibrante (`default_texture_filter=0` / Nearest no Godot 4.7).
- **Resolução e Escala:** Jogo mobile 2D retrato (`360×640`, escala fracionária `scale_mode="fractional"`, `Snap to Pixel` ativo).
- **Organização de Assets (`images/`, raiz e loja):**
  - Ícone principal do jogo (`icon.png`, `1024×1024` RGB em `#04102c`): Lifa oficial com a Chroma Blade em chamas (`dark_elf_boss_fire_1.png`), escalada em `NEAREST` e centralizada na área segura Android.
  - Sprites finais de jogo ficam recortados quadro a quadro em PNG dentro de `images/characters/`, `images/characters/special/`, `images/slimes/`, `images/bosses/`, `images/hud/`, `images/victory/` e `images/defeat/`.
  - A raiz de `images/` armazena a logo do jogo (`chroma_blade_logo.jpg`), o mapa (`map.jpeg`), os fundos de combate (`scene_*.jpeg`), os rodapés dos níveis 81–100 (`select_person_element_80.png`) e 101–121 (`select_person_element_100.png`) e artes-base/folhas de origem; `images/studio/` armazena os assets da marca do estúdio (`wyvern_senpai_logo_banner.png`); `store_assets/` guarda peças da Play Store (`icon_512x512.png`, `feature_graphic_1024x500.png`, `screenshots/`); `img_temp/` guarda rascunhos.

## PERSONAGENS OFICIAIS

### 1. Lara (Guerreira dos Elfos Superiores — `elf_*` / `lara_*`)
- **Aparência:** Pele clara, longos cabelos loiros sem franja, olhos verdes marcantes e orelhas pontudas visíveis (`elf_talk.png` recortada rente às botas, sem resíduos).
- **Traje:** Armadura de couro verde com capa verde-escura e detalhes dourados.
- **Arma:** Arco Espiritual de madeira esculpido concedido por Elaine.
- **Pose pós-diálogo:** Ao sair de qualquer diálogo para combate, assume imediatamente sprite de ataque (padrão `elf_fire_attack.png`, ou o elemento salvo da Lara).
- **Variantes Elementais das Flechas (Fogo, Água, Terra, Vento, Relâmpago e Gelo):**
  - **Fogo:** Flecha flamejante em vermelho/laranja com brasas.
  - **Água:** Flecha fluida azul-claro com bolhas.
  - **Terra:** Flecha verde-terra com fragmentos de rocha e folhagens.
  - **Vento:** Flecha ciano e branca com anéis de vento e brilhos.
  - **Relâmpago (nível 81+):** Flecha elétrica dourada/amarela com descargas e faíscas.
  - **Gelo (nível 101+):** Flecha glacial azul-cristal com cristais de gelo.

### 2. Alana (Guerreira do Povo Fera — assets internos `semihuman_*` / `alana_*`)
- **Diretriz de texto:** No jogo e no site, identifique Alana exclusivamente como **guerreira do povo fera** (não use os termos "felina" nem "semihumana" em textos visíveis ao jogador).
- **Aparência:** Pele clara, traços animais (orelhas e cauda), cabelos longos castanho-escuro sem franja e olhos castanhos claros (`semihuman_talk.png` limpa abaixo dos pés).
- **Traje:** Top curto, calça escura de combate e botas de couro.
- **Armas:** Adagas Gêmeas de lâmina curva concedidas por Elaine.
- **Pose pós-diálogo:** Ao sair de qualquer diálogo para combate, assume imediatamente sprite de ataque (padrão `semihuman_fire_attack.png`, ou o elemento salvo da Alana).
- **Variantes Elementais das Adagas Duplas (Fogo, Água, Terra, Vento, Relâmpago e Gelo):**
  - **Fogo:** Adagas envoltas em chamas e brasas.
  - **Água:** Adagas translúcidas em azul-cristal com bolhas.
  - **Terra:** Adagas rústicas esverdeadas com musgo, heras e pedras.
  - **Vento:** Adagas brilhantes em ciano/lilás com redemoinhos de ar.
  - **Relâmpago (nível 81+):** Adagas eletrificadas em dourado/amarelo com raios.
  - **Gelo (nível 101+):** Adagas congeladas em azul-cristal com gelo.

### 3. Anji (Espírito da Luz / Espírito Inferior — `anji_*`, níveis 61–121)
- **Aparência:** Criatura espiritual branca luminosa com energia de luz.
- **Lore e Combate:** Por ser um espírito inferior da luz, pode se envolver diretamente em combate ao lado das heroínas; não usa elemento e dispara golpes e especiais de luz pura (`anji_idle_1..4.png`, `anji_attack_1..4.png`, `anji_special_1..4.png`, `anji_special_fx_1..6.png`, `anji_victory.png`, `anji_defeat.png`).

### 4. Elaine (Grande Espírito, Mestra de Todos os Elementos — `spirit_waiting_1..5.png`, fallback `spirit.png`)
- Grande Espírito e mestra de todos os elementos. Não pode interferir diretamente nos combates; entrega armas espirituais e joias elementais ainda jovens (pois as evoluídas foram roubadas com a Chroma Blade) nos diálogos de abertura, despertares de joias e final do Templo.
- **Animação e Escala (`ElaineSprite`):** repousa no quadro `spirit_waiting_1.png`, dispara o ciclo lento (`1.6 FPS`) em intervalos randômicos longos (`40`–`65s`) e usa `SPIRIT_HEIGHT = 118` para manter cabeça e corpo proporcionais a Lara e Alana (`CHARACTER_HEIGHT = 92`).

### 5. Lifa e Feiticeiro Oculto (Templo — nível 121)
- **Lifa (`dark_elf_boss_*` / `dark_elf_boss_loose_1..6.png`):** elfa negra portadora da Chroma Blade em chamas (`dark_elf_boss_fire_*` também usada no `icon.png`); na derrota do final do Templo usa `LIFA_LOOSE_HEIGHT = 120` para manter proporção fiel às heroínas (`~92 px` em pé).
- **Feiticeiro Oculto (Temporada 2 — `WIZARD_HEIGHT = 118`):** personagem oculto da cena final do Templo (`"???"` em diálogo); não deve ter imagens nem seu nome revelados no site ou nos textos do jogo.

## INIMIGOS (SLIMES E CHEFES)
- **Slimes (`images/slimes/`):** quadros `0..3` e `_hit_0..3`:
  - **Ciclo:** `fire` (vermelho/laranja com chamas), `water` (azul fluido com gotas), `earth` (castanho/verde com pedras e broto), `wind` (lilás/ciano com redemoinhos).
  - **Fora do ciclo:** `stone` (pedra), `lava` (lava vulcânica, mesma proporção do slime de pedra), `vegetable` (vegetal, sem `_hit`), `wood` (madeira), `ice` (gelo) e Slimes de Joia (`gem_yellow`, `gem_blue`, `gem_purple`, `gem_pink`).
- **Chefes (`images/bosses/`):** quadros de idle e `_hit_1..4` (ou `_defend_1..4` e `_loose_1..6` na Lifa):
  - **Nível 20:** Chefe de Terra (`earth_boss`).
  - **Nível 40:** Serpente de Vento (`wind_boss`).
  - **Nível 60:** Javali de Madeira (`wood_boss`).
  - **Nível 80:** Tartaruga de Gelo (`ice_boss`).
  - **Nível 100:** Camaleão da Caverna (`gem_boss_blue`, `gem_boss_pink`, `gem_boss_purple`, `gem_boss_yellow`).
  - **Nível 120:** Pássaro de Fogo (`fire_boss_idle_1..4.png`, `fire_boss_hit_1..4.png`).
  - **Nível 121:** Lifa, Elfa Negra (`dark_elf_boss_{fire,water,earth,wind}_1..4.png`, `_defend_1..4.png`, `dark_elf_boss_loose_1..6.png`).

## HUD, JOIAS, DIÁLOGOS, ROLETA E CENÁRIOS
- **HUD, Menu de Áudio, Roleta e Rodapé (`images/hud/`):**
  - Retratos (`lara_face.png`, `alana_face.png`, `anji_face.png`), ícones de vida (`level_lifes.png`, `level_lifes_10.png`), barras (`select_person_element*.png`, `select_person_element_100_empty.png`, `images/select_person_element_80.png`, `images/select_person_element_100.png`) com quadro central reduzido e direito ampliado, e joias evolutivas (`fire_gem*`, `water_gem*`, `earth_gem*`, `wind_gem*`, `lightning_gem_40.png`, `ice_gem_40.png`). Nos níveis `81`–`121`, os ícones de relâmpago e gelo na barra esquerda mantêm exatamente o mesmo tamanho visual dos ícones centrais.
  - **Roleta de Bônus (`bonus_wheel_screen.gd`):** `roulette_wheel_4.png`, `roulette_wheel_6.png`, `roulette_frame.png`, `roulette_pointer.png`, `roulette_spin_btn.png`, `roulette_ok_btn.png` e ícones `roulette_prize_{atk5,atk10,life2,life5,spc1,spc3}.png`.
  - **Menu de Áudio (`32×32`, estilo pedra e ouro):** botão `menu_icon.png` fixado no canto inferior direito logo acima das joias do rodapé, abrindo painel com ícones de ligar/desligar música (`music_on.png` / `music_off.png`) e efeitos sonoros (`sfx_on.png` / `sfx_off.png`).
- **Caixa de Diálogo (`SpiritDialogue` + `dialog_box.png`):**
  - Fatiada verticalmente em 3 tiras (`AtlasTexture` no topo, miolo de pedra e rodapé) para expandir a altura (`HEIGHT_BOOST = 40`) sem deformar bordas douradas, gemas, plaquinha de nome ou losango de avanço.
  - Interior mantém a cor natural de pedra de `dialog_box.png` (sem escurecimento artificial no centro — apenas a plaquinha do nome é escura); legibilidade garantida por fonte `16 px` (`mín. 13 px`) ajustada por fala, `outline_size = 2` e sombra (`_SHADOW_COLOR`).
- **Tutoriais Interativos (`CombatTutorial`):**
  - Estilo vídeo com capítulos navegáveis e interação ao vivo para combate básico (`1`) e todos os especiais: Fogo (`10`), Água (`21`), Terra (`30`), Vento (`41`), Relâmpago (`81`) e Gelo (`101`).
  - Comparações elementais exibem **joia > slime**; barra inferior e slot exibem as **joias evoluídas** correspondentes a cada fase e na ordem real da tela (`[Raio]` à esquerda nos níveis `81+`; `[Raio, Gelo]` à esquerda nos níveis `101+`, seguidos de Fogo, Água, Terra e Vento). Relâmpago e Gelo usam 2 cartões (`-5` vantagem e `-3` demais, sem cartão de `0` dano).
- **Biomas da Campanha (1–121) — Perspectiva 2.5D retrato (9:16), área central limpa para o grid 5×5:**
  - **Praia (`1–19`):** `scene_beach.jpeg` — areia dourada, mar turquesa, coqueiros e rochas costeiras; slimes posicionados exclusivamente sobre a areia seca (`x=145..325`, `y=204..399`), sem invadir o mar.
  - **Savana (`20–40`):** `scene_savanna.jpeg` — terra batida amarelada, acácias e vegetação seca.
  - **Floresta (`41–60`):** `scene_forest.jpeg` — mata fechada, árvores gigantes, musgos e cipós.
  - **Cachoeira (`61–80`):** `scene_waterfall_v2.jpeg` — encostas rochosas, queda d'água e piscina natural sem poluir a área central.
  - **Caverna de Cristais (`81–100`):** `scene_cave.jpeg` — subterrâneo escuro com estalactites e cristais amarelos, rosas, azuis e roxos.
  - **Vulcão (`101–120`):** `scene_vulcan.jpeg` — solo vulcânico e lava.
  - **Templo Ancestral (`121`):** `scene_temple.jpeg` — santuário de pedra com runas e tochas.

## REGRA DE EXECUÇÃO
Ao criar ou ajustar qualquer asset (personagem, variação elemental, slime, chefe, joia de HUD, diálogo, ícone ou cenário), preserve estas diretrizes visuais, a consistência de escala em pixels inteiros e os nomes/convenções de quadros usados em `images/`.
