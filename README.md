<div align="center">

<h1>
  <a href="https://S4NKALP.github.io/keycodex">KeyCodeX</a>
</h1>

<p>
  <a href="https://github.com/S4NKALP/keycodex/blob/main/LICENSE">
    <img alt="License" src="https://img.shields.io/github/license/S4NKALP/keycodex?style=for-the-badge&color=eee&logo=github">
  </a>
  <a href="https://github.com/S4NKALP/keycodex/stargazers">
    <img alt="Stars" src="https://img.shields.io/github/stars/S4NKALP/keycodex?style=for-the-badge&color=98c379&label=Stars">
  </a>
  <a href="https://github.com/S4NKALP/keycodex/pulse">
    <img alt="Last Updated" src="https://img.shields.io/github/last-commit/S4NKALP/keycodex?style=for-the-badge&color=e06c75">
  </a>
</p>

<h3>Handcrafted Neovim setup for the ultimate CLI development experience.</h3>

<figure>
  <img src="assets/screenshot.png" alt="KeyCodeX screenshot" style="border-radius: 10px; box-shadow: 0 4px 30px rgba(0, 0, 0, 0.5); max-width: 100%; height: auto;">
</figure>

</div>

---

## Features

- **Native Plugin Management**
  - Uses Neovim's built-in `vim.pack` and a committed `nvim-pack-lock.json` for reproducible installs.
  - Interactive manager with `:PackUI` / `<leader>ps` (update, delete, inspect, open plugin paths).
  - Missing plugins are installed by `vim.pack.add()` on the first launch.

- **Powered by [Snacks.nvim](https://github.com/folke/snacks.nvim)**
  - **Picker**: files, grep, projects, git log/status/branches, LSP symbols, undo, todo comments.
  - **Notifier**: notification history (`<leader>oN`) and LSP attach messages.
  - **Indent / Statuscolumn / Zen / Dim / Rename / Bufdelete / Profiler**.

- **UI & UX**
  - Custom `KEYCODEX` start screen (`lua/dashboard.lua`), no dashboard plugin.
  - `gruvbox` with hand-tuned highlights, transparent background.
  - **Mini ecosystem**: files (`<leader>ee`), icons, pairs, ai textobjects, surround, splitjoin,
    bracketed motions, diff overlay, custom statusline.
  - **Smart column**: `colorcolumn` appears only when a line exceeds 120 columns.

- **Developer Productivity**
  - **LSP**: native `vim.lsp.config` / `vim.lsp.enable`, Mason for installation.
  - **Completion**: `blink.cmp` with Rust fuzzy matcher, LSP/path/snippet/buffer sources.
  - **Format on save**: `conform.nvim`; toggle with `<leader>tf`, skip with `<leader>wn`.
  - **Lint on save and on insert leave**: `nvim-lint`.
  - **Treesitter**: `nvim-treesitter` highlighting + indentation for configured languages (folds via Treesitter expr).
  - **Git**: `gitsigns` (signs, inline blame), `mini.diff` overlay (`<leader>gd`), `codediff` history.
  - **Multicursor**: Neovim 0.13 core via `gm` (`Q`/`zq{motion}`, `q=` follow, `gQ`, `]C`/`[C`), macros unchanged (`q`/`Q`) — no plugin.
  - **Secure env**: `.env` values are concealed except the line being edited, `<leader>et` toggles.
  - **Auto-directory**: saving `dir/new_file` creates parent folders.
  - **Paste reindent**: pasted code snaps to the surrounding indentation.
  - **OpenCode**: in-editor AI panel under `<leader>O`.

---

## Installation

```bash
# System tools first: see prerequest.txt
git clone https://github.com/S4NKALP/keycodex ~/.config/nvim

# Launch Neovim - missing plugins install automatically
nvim
```

The first launch also installs every LSP server, formatter, linter and tree-sitter parser listed
in [`lua/extensions.lua`](./lua/extensions.lua) via Mason's `ensure_installed`. `:Mason` is only
needed to add or remove tools by hand, and `:TSInstallAll` to re-run the parser install.

---

## Project Structure

- [`init.lua`](./init.lua) - Entry point.
- [`lua/`](./lua/) - Core logic.
  - [`pack_helper.lua`](./lua/pack_helper.lua) - `add()` wrapper over `vim.pack` + build hooks.
  - [`packui.lua`](./lua/packui.lua) - Interactive plugin manager UI.
  - [`keys.lua`](./lua/keys.lua) - Leader, base keymaps, yank/copy helpers.
  - [`options.lua`](./lua/options.lua) - Options, providers, `filetype` additions.
  - [`autocmd.lua`](./lua/autocmd.lua) - Smart column, `.env` masking, auto-mkdir, LSP attach.
  - [`lsp.lua`](./lua/lsp.lua) - Per-server LSP settings and capabilities.
  - [`paste.lua`](./lua/paste.lua) - Reindent pasted text.
  - [`dashboard.lua`](./lua/dashboard.lua) - `KEYCODEX` start screen.
  - [`extensions.lua`](./lua/extensions.lua) - Lists of parsers, servers, formatters, linters.
- [`plugin/`](./plugin/) - Plugin configuration (loaded in filename order).
  - [`01-lsp.lua`](./plugin/01-lsp.lua) - Mason.
  - [`coding.lua`](./plugin/coding.lua) - conform, nvim-lint, todo-comments, code actions, diagnostics.
  - [`editor.lua`](./plugin/editor.lua) - blink.cmp, Navigator, hardtime, visual-multi, tabout, hlslens.
  - [`git.lua`](./plugin/git.lua) - gitsigns, codediff.
  - [`mini.lua`](./plugin/mini.lua) - Mini modules and statusline.
  - [`refactor.lua`](./plugin/refactor.lua) - refactoring.nvim, picked through the snacks picker.
  - [`snacks.lua`](./plugin/snacks.lua) - Snacks modules, layouts, LSP notifications.
  - [`tools.lua`](./plugin/tools.lua) - OpenCode, toggleterm, wakatime.
  - [`treesitter.lua`](./plugin/treesitter.lua) - Parsers, highlighting, autotag, matchup.
  - [`ui.lua`](./plugin/ui.lua) - Colorscheme, markview, color highlighter, showkeys.
  - [`whichkey.lua`](./plugin/whichkey.lua) - Keymap groups and labels.

---

## Keybindings

Leader is `<Space>`. Pressing `<leader>` waits for **which-key** to list everything.

| Key | Action |
| --- | --- |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fp` | Projects |
| `<leader>ee` | File explorer (mini.files) |
| `<leader>ef` | Open file under cursor (paths, `path:line`, Python imports) |
| `<leader>ps` | Plugin manager (`:PackUI`) |
| `<leader>.` | Code action |
| `<leader>rr` | Rename symbol |
| `<leader>rf` | Refactor (inline/extract, snacks picker) |
| `<leader>rd` / `<leader>rj` | Definition / usages |
| `<leader>cf` | Format buffer |
| `<leader>tf` | Toggle autoformat |
| `<leader>wn` | Write without formatting |
| `<leader>oc` | Toggle codelens |
| `<leader>gd` | Toggle diff overlay |
| `gm` / `zq{motion}` / `q=` | Multicursor toggle (core) / place by motion / follow (`gQ`, `]C`/`[C`); `q`/`Q` = macros |
| `<leader>wz` | Zen mode |
| `<leader>t1` / `<leader>t2` | Toggle terminal |
| `<C-hjkl>` | Move across tmux/nvim splits |
| `<C-\>` | Previous pane |

---

## Multicursor (Neovim 0.13 core)

**Keys:** `gm` toggles a cursor (mapped to core `Q`). Macros: `q`/`Q` unchanged.

**VSCode-like recipes:**
- **Select all occurrences (like Ctrl+Shift+L / Select All Occurrences):** cursor on word → `zq*` → edit once (e.g. `ciwnew<Esc>`).
- **Add cursors manually (like Ctrl+D stepwise):** move to each spot → `gm` to toggle/add. Or `<C-LeftMouse>` click to add.
- **Column/lines feel:** select lines in Visual Line (`V`) then use motions per need; for word-by-word in paragraph `vipzqw`. For quick column edits, Visual Block (`Ctrl-V`) is often faster.
- **Edit:** type or run edits (`ciw`, `cw`, `A`, `I`, `x`, …) — cascades to all cursors. Undo/redo `u`/`<C-r>` is atomic.
- **Clear all:** `CTRL-L`. Jump between cursors: `]C` / `[C`. Restore last session: `gQ`.
- **Follow mode (rare):** `q=` toggle; cursor-relative motions replay per cursor. Usually leave off.
- **Number column:** place cursors → `g<C-A>`.

Notes: per-cursor registers joined on exit (implicit clipboard may update on exit), folds ignored in replay, time-travel undo/reload clears cursors.

---

<div align="center">
  <p>Handcrafted by <a href="https://github.com/S4NKALP">Sankalp</a></p>
</div>
