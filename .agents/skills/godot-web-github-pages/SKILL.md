---
name: godot-web-github-pages
description: Configure, export, and embed Chroma Blade (Godot 4.7.2) as a playable Web/HTML5 game inside a static GitHub Pages site without SharedArrayBuffer breakage. Use when setting up the Web export preset, troubleshooting GitHub Pages CORS/COOP/COEP issues, or embedding the portrait 360x640 game frame in the website.
---

# Godot 4.7 Web Export no GitHub Pages (Jogar no Navegador)

Use esta skill para preparar a opção **"Jogar no Navegador"** de **Chroma Blade** compatível com hospedagem estática no **GitHub Pages**.

## 1. Limitação Crítica do GitHub Pages (Threads / SharedArrayBuffer)

O GitHub Pages **não** permite configurar cabeçalhos HTTP customizados (`Cross-Origin-Opener-Policy: same-origin` e `Cross-Origin-Embedder-Policy: require-corp`).

- **Abordagem padrão recomendada para Godot 4.7 no GitHub Pages:**
  - Configure o preset `Web` em [export_presets.cfg](../../../export_presets.cfg) com **Thread Support desativado (`variant/thread_support=false`)** (export single-thread). Isso elimina a dependência de `SharedArrayBuffer` e funciona nativamente no GitHub Pages sem service workers extras.
- **Alternativa (somente se precisar de threads):**
  - Inclua `coi-serviceworker.js` na mesma pasta de `play.html` e registre-o antes do bootstrap do Godot, ciente de que exige reload automático na primeira visita.

## 2. Configurando e Exportando o Build Web (Godot 4.7.2)

1. Garanta que os templates de exportação **Web** do Godot `4.7.2` estejam instalados no editor/máquina antes de exportar.
2. No preset `"Web"` em `export_presets.cfg`:
   - Mantenha `include_filter="*.cfg,*.mpeg"`, `custom_features="demo_20"` (que limita a Demo Web até o nível 20 via `ProgressStore.DEMO_MAX_LEVEL`) e `exclude_filter` removendo trilhas acima do nível 20 (`music_forest.mpeg`, `music_waterfall.mpeg`, `music_cave.mpeg`, `Music_vulcan.mpeg`, `music_temple.mpeg`) para reduzir o `.pck`.
   - Use **progressive/lazy loading** na página web (inicie o `.wasm`/`.pck` apenas após clique em **"Jogar no Navegador"**).
3. Comando headless de exportação para a pasta publicada do site (ex.: `docs/chromablade/play/`), seguido do fracionamento do `index.pck` em partes `< 50 MB` para o GitHub Pages (`split_web_pck.py`):
   ```bash
   /home/augustojlemes/.local/share/godot/Godot_v4.7.2-stable_linux.x86_64 --headless --path . --export-release "Web" docs/chromablade/play/index.html
   python3 .agents/skills/godot-web-github-pages/scripts/split_web_pck.py docs/chromablade/play
   ```
   - Ao publicar o repositório estático público separado (`https://gutonanet.github.io/wyvern-senpai-site/`), copie apenas os arquivos finais de `docs/` (sem `.gd`, `.tscn`, `.tres`, `.cfg`, `.csv`, `.gdignore` nem `CNAME` se o domínio próprio ainda não estiver apontado).
4. Como o GitHub rejeita arquivos individuais acima de `100 MB` no `git push` e o `index.pck` do projeto excede esse limite, divida o `.pck` em partes de `46 MB` (`index.pck.part0..N`) e aplique o loader `fetch` em `docs/chromablade/play/index.html`:
   ```bash
   python3 .agents/skills/godot-web-github-pages/scripts/split_web_pck.py docs/chromablade/play
   ```
5. Garanta `.gdignore` e `.nojekyll` na raiz de `docs/` (e `.gdignore` em `docs/chromablade/play/`) para que:
   - o Godot não indexe nem importe os arquivos HTML/JS/WASM gerados dentro do projeto;
   - o GitHub Pages não ignore arquivos com prefixo `_` ou altere assets estáticos.

## 3. UX do Player Retrato (`360×640` / `9:16`) no Site

- **Desktop:** exiba o canvas Godot centralizado em uma moldura de console/smartphone `9:16` (`max-height: 85vh; aspect-ratio: 9 / 16`), com botão **Tela Cheia** e painel lateral/inferior resumindo controles de mouse/toque (tocar slime ataca, segurar heroína por 2s dispara especial, clicar nas joias troca o elemento).
- **Mobile:** adapte o container para preencher a largura/altura útil com `viewport-fit=cover` e instrução clara de áudio (navegadores exigem o primeiro clique/toque para destravar som).
- **Save na Web (`user://`):** no navegador, `ProgressStore`, `LocaleManager` e `Music` gravam em **IndexedDB** por origem; evite alterar caminhos `user://` sem avisar o jogador.

## 4. Checklist de Verificação Local

O protocolo `file://` bloqueia WebAssembly. Sempre teste via servidor HTTP local:
```bash
python3 -m http.server 8080 --directory docs
```
Verifique no navegador:
1. Carregamento sem erro de `SharedArrayBuffer` ou MIME `.wasm`.
2. Seleção de idioma (`language_screen`), abertura (`start_screen`), transição para o mapa/praia e reprodução de áudio `.mpeg` após interação.
3. Redimensionamento nítido em `viewport` retrato sem cortes nas joias inferiores nem no botão de áudio.
