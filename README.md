# 🧮 Calculadora Portátil

Calculadora básica para Windows que roda direto do pendrive — **zero instalação**.

## ✨ Características

- **Portátil**: Copie o `.exe` para o pendrive e use em qualquer Windows
- **Leve**: ~3-5 MB apenas
- **Modo escuro/claro**: Detecta automaticamente o tema do Windows
- **Histórico**: Guarda últimos 20 cálculos (clique para reutilizar)
- **Teclado**: Suporte completo via teclado numérico
- **Interface moderna**: Touch-friendly, responsiva

## 🚀 Como usar

### Opção 1: Baixar pronto (recomendado)
1. Vá em [Releases](../../releases)
2. Baixe `calculadora-portatil-x.x.x-x86_64-pc-windows-msvc.exe`
3. Copie para o pendrive
4. Clique duas vezes e use!

### Opção 2: Compilar você mesmo

#### Pré-requisitos
- [Rust](https://rustup.rs/) (`curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh`)
- [Node.js 18+](https://nodejs.org/)
- [Microsoft Visual C++ Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/) (Windows)

#### Passos
```bash
# Clone o repo
git clone https://github.com/seu-usuario/calculadora-portatil.git
cd calculadora-portatil

# Instale dependências
npm install

# Desenvolvimento (hot reload)
npm run dev

# Build de produção (gera .exe na pasta src-tauri/target/release/bundle/msi/)
npm run build
```

## 📁 Estrutura do Projeto

```
calculadora-portatil/
├── index.html        # Interface
├── style.css         # Estilos (dark/light automático)
├── main.js           # Lógica da calculadora
├── Cargo.toml        # Config Rust
├── tauri.conf.json   # Config Tauri
├── src/
│   └── main.rs       # Entry point Rust
├── icons/
│   └── icon.ico      # Ícone do app
└── README.md
```

## ⌨️ Atalhos de Teclado

| Tecla | Ação |
|-------|------|
| `0-9` | Números |
| `.` | Ponto decimal |
| `+ - * /` | Operadores |
| `Enter` / `=` | Calcular |
| `Escape` | Limpar (C) |
| `Backspace` | Apagar (⌫) |
| `%` | Porcentagem |

## 🛠 Personalização

### Mudar cores
Edite as variáveis CSS em `style.css`:
```css
:root {
  --bg: #1e1e2e;        /* Fundo principal */
  --btn-op: #ff79c6;    /* Cor operadores */
  --btn-eq: #50fa7b;    /* Cor botão = */
  /* ... */
}
```

### Mudar tamanho da janela
Edite `tauri.conf.json`:
```json
"windows": [{
  "width": 320,
  "height": 480,
  "resizable": false
}]
```

## 📦 Build para distribuição

O comando `npm run build` gera:
- **MSI Installer**: `src-tauri/target/release/bundle/msi/calculadora-portatil_1.0.0_x64_en-US.msi`
- **Executável standalone**: `src-tauri/target/release/calculadora-portatil.exe`

**Para pendrive**: Copie apenas o `.exe` da pasta `release/`.

## 🔧 Tecnologias

- **Tauri 2** — Framework Rust + Web (binário nativo tiny)
- **Rust** — Backend seguro e rápido
- **HTML/CSS/JS** — Frontend moderno sem frameworks pesados
- **WebView2** — Engine do Edge (já incluso no Windows 10/11)

## 📄 Licença

MIT — Use livremente, inclusive comercialmente.

---

**Feito para rodar no pendrive 😉**