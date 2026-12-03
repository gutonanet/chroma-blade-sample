---
name: chroma-blade-web-showcase
description: Build and curate the Chroma Blade web section covering story/lore, characters, biomes, complete interactive gameplay tutorial, and poster/screenshot gallery sourced directly from the Godot project files. Use when authoring Chroma Blade lore pages, interactive combat tutorials, element calculators, or poster showcases.
---

# Chroma Blade — História, Tutorial Completo e Galeria de Pôsteres

Use esta skill para construir a área dedicada de **Chroma Blade** no site estático com fidelidade total às regras reais e à narrativa do jogo.

## 1. Fontes Oficiais da Verdade (Consulte Antes de Escrever)

Nunca escreva números, diálogos ou nomes de memória. Leia os arquivos do projeto antes de gerar texto ou widgets:
- **Regras de combate e danos:** [combat.cfg](../../../config/combat.cfg) e [combat_rules.gd](../../../scripts/combat_rules.gd)
- **Diálogos e textos localizados (14 idiomas):** [ui.csv](../../../config/ui.csv)
- **Fluxos de diálogo e final:** [spirit_dialogue.gd](../../../scripts/spirit_dialogue.gd) e [temple_ending.gd](../../../scripts/temple_ending.gd)
- **Tutoriais originais do jogo:** [combat_tutorial.gd](../../../scripts/combat_tutorial.gd)
- **Fases, HP dos chefes e progressão (`1–121`):** `resources/levels/level_*.tres` e [level_config.gd](../../../scripts/level_config.gd)

## 2. Seção de História, Personagens e Biomas

Estruture a narrativa em blocos visuais claros (sem spoilers excessivos do final no topo; use spoiler colapsável para o desfecho do Templo):
- **Elenco Principal:**
  - **Lara** (Guerreira que representa os elfos superiores — sprites internos `images/characters/elf_*`)
  - **Alana** (Guerreira do povo fera; **nunca** citar "felina" ou "semihumana" nos textos visíveis — sprites internos `images/characters/semihuman_*`)
  - **Anji** (Espírito da Luz; por ser um espírito inferior, ela pode se envolver em combate nos níveis `61–121`, `images/characters/anji_*`)
  - **Elaine** (Grande Espírito, mestra de todos os elementos; não interfere diretamente, concede armas espirituais e joias elementais ainda jovens — `images/characters/spirit_waiting_*.png`)
  - **Antagonista:** **Lifa** (Elfa Negra portadora da Chroma Blade, nível `121`); o feiticeiro da 2ª temporada é personagem oculto e **não deve ter imagens nem seu nome revelados no site**.
- **Jornada pelos 7 Biomas (`1–121`):**
  1. Praia (`1–19`) — `scene_beach.jpeg`
  2. Savana (`20–40`, Chefe Terra no `20`) — `scene_savanna.jpeg`
  3. Floresta (`41–60`, Chefe Madeira no `60`; Serpente de Vento encerra a Savana no `40`) — `scene_forest.jpeg`
  4. Cachoeira (`61–80`, entrada de Anji no `61`, Chefe Gelo no `80`) — `scene_waterfall_v2.jpeg`
  5. Caverna de Cristais (`81–100`, Arma Relâmpago no `81`, Camaleão no `100`) — `scene_cave.jpeg`
  6. Vulcão (`101–120`, Arma Gelo no `101`, Pássaro de Fogo no `120`) — `scene_vulcan.jpeg`
  7. Templo Ancestral (`121`, Lifa + encerramento) — `scene_temple.jpeg`

## 3. Explicação das Mecânicas & Tutorial Interativo Mais Completo

A versão web deve ir além das telas rápidas do mobile, explicando **por que** cada jogada funciona e permitindo **simulação interativa em JS**:
1. **Tabuleiro 5×5 e Reserva:** quando um slime morre, outro da reserva ocupa a mesma posição até zerar tabuleiro e reserva.
2. **Ciclo Elemental Principal (`Fogo → Terra → Vento → Água → Fogo`):**
   - **Vantagem:** `5` de dano + `5` pontos + **respingo (`splash = 3`)** nos 8 vizinhos (incluindo diagonais) do mesmo elemento.
   - **Neutro:** `3` de dano e `3` pontos.
   - **Mesmo elemento:** `0` de dano.
   - Use as imagens das **joias evoluídas** na ordem real de combate (`[Raio, Gelo, Fogo, Água, Terra, Vento]` conforme os desbloqueios).
3. **Crítico e Golpe Especial:**
   - Tanto ataque normal quanto especial têm **25% de chance crítica** (`2×` dano).
   - **Segurar a heroína (2s):** libera o ataque especial em todos os slimes visíveis (sem respingo).
4. **Slimes Fora do Ciclo e Desbloqueios:**
   - **Pedra** (5 HP), **Lava** (5 HP; vento/água tiram 3, fogo/terra tiram 1), **Vegetal** (1 HP), **Madeira** (5 HP), **Gelo** (5 HP) e **Slimes de Joia** (amarelo, azul, roxo, rosa — 5 HP).
   - **Relâmpago (`81+`):** `5` + respingo `3` em Água/Vento; `3` nos demais (nunca `0`).
   - **Gelo (`101+`):** `5` + respingo `3` em Fogo/Terra; `3` nos demais (nunca `0`).
   - **Anji (`61+`):** luz pura sem elemento (`4` normal / `8` crítico; `20` / `40` em chefes compatíveis).
5. **Chefes e Roleta Bônus:**
   - Explique a mecânica de **30% de esquiva/erro** nos chefes, a Lifa (que alterna elementos e também desvia `30%` de especiais) e os bônus da **Roleta de 12h** (`+5/+10` ataques, `+2/+5` vidas, `+1/+3` especiais).
6. **Widget Interativo Web (Recomendado):**
   - Crie uma calculadora/mini-simulador HTML+JS onde o visitante escolhe **Heroína + Joia** vs **Alvo (Slime/Chefe)** e vê ao vivo: dano base, dano crítico, respingo nos 8 vizinhos e dica tática — usando exatamente as regras de `combat.cfg`.

## 4. Galeria de Pôsteres e Capturas

- Organize uma pasta dedicada dentro do site (ex.: `docs/assets/img/chroma-blade/posters/` e `screenshots/`) copiando e padronizando os pôsteres aprovados e capturas de `store_assets/`.
- Implemente grade responsiva com filtros simples (`Pôsteres`, `Biomas & Chefes`, `Arte do Estúdio`), legendas bilíngues ou em PT/EN e **lightbox** com navegação por teclado (`Esc`, `←`, `→`) e toque.
- Use `loading="lazy"` nos itens abaixo da dobra e informe proporção (`aspect-ratio`) para evitar salto de layout (CLS).
