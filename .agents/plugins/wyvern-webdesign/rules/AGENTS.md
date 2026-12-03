# Regras do Plugin Wyvern Webdesign

- Sites estáticos mantidos dentro do repositório do jogo (ex.: `docs/`) **devem** conter um arquivo vazio `.gdignore` na pasta raiz do site para evitar reimportação pelo Godot 4.7, e um arquivo vazio `.nojekyll` para servir corretamente no GitHub Pages.
- Sprites em pixel art de Chroma Blade exibidos no site **devem** preservar bordas nítidas (`image-rendering: pixelated`) e nunca depender de paths fora da pasta pública do site (copie/otimize os assets necessários para dentro da pasta web).
- Todo conteúdo sobre história, personagens, joias, chefes, danos e níveis no site **deve** ser conferido diretamente em `config/combat.cfg`, `config/ui.csv`, `scripts/` e `resources/levels/`.
- Não modifique scripts GDScript do jogo nem `export_presets.cfg` de Android sem validação headless (`godot --headless --path . --scene res://scenes/beach_screen.tscn --quit`).
