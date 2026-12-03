---
name: wyvern-web-hub
description: Design and build the static Wyvern Senpai studio showcase website for GitHub Pages (multi-project portfolio hub, retro-fantasy design system, pixel-art CSS rules, responsive layout, privacy/store pages, and GitHub Pages deployment from docs/ or Actions). Use when scaffolding, styling, or updating the studio site architecture or project cards.
---

# Wyvern Senpai — Site Estático de Projetos (GitHub Pages)

Use esta skill para arquitetar, estilizar e publicar o site estático multi-projetos do estúdio **Wyvern Senpai** no GitHub Pages, com estrutura preparada para crescer além de **Chroma Blade**.

## 1. Estrutura Recomendada do Site

- **Se publicado no próprio repositório (`docs/`):**
  ```text
  docs/
  ├── .gdignore                 # OBRIGATÓRIO: impede o Godot de importar assets web
  ├── .nojekyll                 # Evita processamento Jekyll no GitHub Pages
  ├── index.html                # Home do estúdio Wyvern Senpai + grade de projetos
  ├── assets/
  │   ├── css/
  │   │   ├── tokens.css        # Paleta, tipografia e espaçamentos
  │   │   └── site.css          # Layout responsivo, cards, modal/lightbox
  │   ├── js/
  │   │   ├── main.js           # Navegação, menu mobile e dados de projetos
  │   │   └── projects.js       # Catálogo declarativo de projetos (fácil de expandir)
  │   └── img/
  │       ├── studio/           # Logo e banner (ex.: wyvern_senpai_logo_banner.png)
  │       └── chroma-blade/     # Cópias web-safe de ícones, sprites, capturas e pôsteres
  └── chroma-blade/
      ├── index.html            # Hub de Chroma Blade (história, tutorial, pôsteres, jogar)
      ├── play.html             # Player dedicado em navegador (Godot Web export)
      ├── privacy.html          # Política de Privacidade (link para Google Play)
      └── play/                 # Artefatos do export Web (somente quando habilitado)
  ```
- **Alternativa em repositório separado (`gutonanet.github.io` ou `wyvern-senpai-site`):** útil se este repositório passar a privado no futuro (no GitHub Free, Pages gratuito requer repositório público).

## 2. Identidade Visual e Design System

- **Referência principal da marca:** [wyvern_senpai_logo_banner.png](../../../images/studio/wyvern_senpai_logo_banner.png) e [icon.png](../../../icon.png).
- **Direção estética (Retrô 16-bits + Fantasia Editorial):**
  - Fundo escuro profundo inspirado no ícone (`#04102c` / `#081636`), superfícies em pedra/ardósia escura com bordas douradas sutis e acentos luminosos das joias elementais (Fogo, Água, Terra, Vento, Relâmpago, Gelo).
  - Misture títulos com caráter retrô/arcade legível com corpo em sans-serif moderna de alta legibilidade (`16px+` base, contraste WCAG AA+).
- **Preservação de Pixel Art no CSS:**
  ```css
  .pixel-art {
    image-rendering: pixelated;
    image-rendering: crisp-edges;
  }
  ```
  Nunca estique sprites pequenos em porcentagens arbitrárias sem necessidade; prefira múltiplos inteiros (`2×`, `3×`, `4×`) dentro dos cards.

## 3. Catálogo Escalável de Projetos

Centralize os projetos em um array/JSON declarativo (`assets/js/projects.js`, com dados e lore detalhados de Chroma Blade em `assets/js/chroma-data.js`), onde cada projeto define:
- `slug`, `title`, `tagline`, `status` (ex.: `"Em Teste Fechado • Lançamento 15/12"`, `"Lançado"`, `"Em desenvolvimento"`, `"Protótipo"`), `platforms` (`["Android", "Web Demo (Níveis 1–20)"]`), `cover`, `pageUrl`, `storeUrl`, além do QR Code da Play Store (`assets/img/chroma-blade/qrcode-google-play.png`).
- Para hospedagem pública sem código-fonte do jogo, publique os arquivos estáticos de `docs/` no repositório separado `wyvern-senpai-site` (removendo `.gdignore` e mantendo `.nojekyll`).
- **Chroma Blade** entra como projeto em destaque no topo da home, com acesso direto para História, Mecânicas & Tutorial, Pôsteres e Jogar no Navegador.

## 4. Publicação e Validação no GitHub Pages

1. Use **caminhos relativos** (ou base configurável) para funcionar tanto em `https://gutonanet.github.io/chroma-blade/` (Project Page) quanto em domínio raiz customizado.
2. Nunca deixe links apontando para `../images/...` fora de `docs/` — no GitHub Pages só o diretório publicado (`docs/` ou artifact do Actions) existe online.
3. Valide localmente via servidor estático antes de publicar:
   ```bash
   python3 -m http.server 8080 --directory docs
   ```
4. Confira ausência de erros `404` no console, responsividade em `360px` (mobile) e `1280px+` (desktop), metadados OpenGraph (`og:image`, `og:title`, `og:description`) e preservação de `.gdignore` se `docs/` estiver no repo Godot.
