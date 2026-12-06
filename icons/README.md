# Ícones

## Para gerar o `icon.ico`:

### Opção 1: Online (mais fácil)
1. Acesse https://convertio.co/svg-ico/ ou https://cloudconvert.com/svg-to-ico
2. Faça upload do `icon.svg`
3. Baixe como `icon.ico` (coloque nesta pasta)

### Opção 2: ImageMagick (linha de comando)
```bash
magick icon.svg -define icon:auto-resize=256,128,64,48,32,16 icon.ico
```

### Opção 3: VS Code Extension
- Instale "SVG to ICO" ou similar
- Clique com botão direito no `icon.svg` > "Convert to ICO"

---

## Tamanhos necessários no .ico:
- 256x256 (Vista+)
- 128x128
- 64x64
- 48x48 (taskbar)
- 32x32 (alt-tab)
- 16x16 (title bar)

O Tauri usa o `icon.ico` configurado no `tauri.conf.json`.