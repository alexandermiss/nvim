# 💤 LazyVim Custom Neovim Configuration

> **This is my personal Neovim configuration, crafted for my own workflow and preferences.**

A highly customized Neovim setup powered by [LazyVim](https://github.com/LazyVim/LazyVim), tailored for modern development with robust language support, productivity plugins, and ergonomic enhancements.

---

## ✨ Features

- **Powered by LazyVim:** Fast, modular, and easy to extend
- **Multi-language Support:** Rust, Python, Java, Flutter & more
- **Curated Plugins:** Effortless integration of essential developer tools
- **Productivity Boosters:** Custom keymaps, autocommands, and buffer modifications
- **Database Integration:** Tools for working with SQL databases (`dadbod`)
- **Modern UI:** Beautiful themes and visuals (e.g., `avante`)
- **Easy Customization:** Structured config files for keymaps, plugins, and settings

---

## 🚀 Getting Started

1. **Clone this repository into your Neovim config directory:**
   ```bash
   git clone https://github.com/alexandermiss/nvim ~/.config/nvim
   ```
2. **Install [Neovim](https://neovim.io/):** v0.9 or later is recommended.
3. **Launch Neovim:**
   ```bash
   nvim
   ```
   LazyVim will bootstrap and install all plugins automatically on first launch.

---

## 🧩 Included Plugins & Integrations

- **Languages:**
  - [x] Rust (`rust-tools`, extra config)
  - [x] Python
  - [x] Java
  - [x] Flutter/Dart (`flutter-tools`)
- **Database:**
  - [x] Dadbod (SQL integration)
- **UI/UX:**
  - [x] Avante theme
- **Editing:**
  - [x] Buffer modifications
  - [x] Custom keymaps
  - [x] Autocommands

See `lua/plugins/` for the full plugin list and per-language settings in `lua/plugins/extras/lang/`.

---

## 📦 Repository Contents

> **Everything in this repo is organized for clarity, modularity, and rapid development.**

### Core Structure
- **`init.lua`** — Main entrypoint, bootstraps all configuration via `lua/config/lazy.lua`.
- **`lua/config/`**
  - `keymaps.lua` — Custom keymaps, including DAP and environment shortcuts.
  - `autocmds.lua` — Autocommands for UI tweaks (e.g., terminal spacing in Kitty).
  - `options.lua` — Extra Vim options and global toggles.
  - `lazy.lua` — Central LazyVim setup and plugin import logic.
- **`lua/plugins/`**
  - `modification.lua` — Custom dashboard, comment config, and more.
  - `avante.lua` — AI assistant (Avante.nvim) with Copilot, Claude, OpenRouter, and image/markdown helpers.
  - `dadbod.lua` — Database integration (UI, completion, config).
  - `dap_ui.lua` — DAP and DAP UI debugging configuration (Python and more).
  - `mini_comment.lua` — Enhanced commenting for SQL and other filetypes.
  - `disabled.lua` — LSP, linter, and formatter tuning (e.g., disables sqlfluff everywhere).
  - **Themes:** All custom themes in `plugins/themes/` (Dracula, Onedark, Kanagawa, Monokai, Material, Github, Oxocarbon, and more). Main theme set in `themes/current_theme.lua`.
  - **Extras:**
    - `extras/lang/python.lua` — Python LSP, DAP, testing, and debugging integration.
    - `extras/lang/java.lua` — Java LSP (JDTLS) and project detection.
    - `extras/lang/rust.lua` — Rust tools (rustaceanvim).
    - `extras/lang/flutter-tools.lua` — Flutter/Dart IDE integration.
- **`ftplugin/java.lua`** — Project-local Java LSP attach/configuration.

### Additional Files
- **`stylua.toml` ** — Formatter

---

## ⚙️ Customization

- **Keymaps:** Edit `lua/config/keymaps.lua`
- **Autocommands:** Edit `lua/config/autocmds.lua`
- **Plugin management:** Add or edit files in `lua/plugins/`
- **LazyVim settings:** Edit `lua/config/lazy.lua`

---

## 📚 Resources & Credits

- [LazyVim Documentation](https://lazyvim.github.io/)
- [Neovim](https://neovim.io/)
- [dadbod.nvim](https://github.com/tpope/vim-dadbod)
- [rust-tools.nvim](https://github.com/simrat39/rust-tools.nvim)
- [flutter-tools.nvim](https://github.com/akinsho/flutter-tools.nvim)

---

> Crafted and maintained with ❤️ for productivity and modern development.
