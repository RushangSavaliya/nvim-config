# Neovim configuration

A modular Neovim setup using `lazy.nvim`, built-in Neovim LSP, Tree-sitter, Blink completion, and Conform formatting.

## Layout

```text
.
├── init.lua                     # Entry point and leader keys
├── .clang-format                # C/C++ formatting style
├── lazy-lock.json               # Locked plugin revisions
├── after/ftplugin/              # Per-filetype indentation overrides
├── lsp/                         # Neovim LSP server definitions
├── lua/
│   ├── core/                    # Options, mappings, autocmds, LSP, terminal, lazy.nvim
│   └── plugins/                 # Plugin specs grouped by purpose
│       ├── completion/
│       ├── editor/
│       ├── git/
│       ├── lsp/
│       ├── navigation/
│       ├── syntax/
│       └── ui/
└── resources/java/              # JDTLS Java formatter profile
```

## Fresh install on Arch Linux

### 1. Install system dependencies

```sh
sudo pacman -Syu
sudo pacman -S --needed neovim git base-devel curl wget unzip tar gzip nodejs npm jdk-openjdk fzf ripgrep fd
```

This configuration needs **Neovim 0.11 or newer** (`vim.lsp.config`/`vim.lsp.enable` are used). Check the installed version with `nvim --version`.

The packages above provide:

- Git and download/archive tools for lazy.nvim and Mason.
- `base-devel` (including a C compiler) for native Tree-sitter parser builds.
- Node.js and npm for Mason-managed language servers and tools distributed through npm.
- A JDK for Java projects and JDTLS. Current JDTLS releases require **Java 21 or newer**; `jdk-openjdk` from current Arch repositories should meet this. Check with `java -version`.
- `fzf`, `ripgrep`, and `fd` for the configured Fzf-Lua pickers.

If you use multiple JDKs, make sure Java 21+ is the runtime available on `PATH` when Neovim starts. A project may use a different Java version for compilation.

### 2. Clone this configuration

For a fresh install, clone it directly to Neovim's config directory:

```sh
git clone https://github.com/RushangSavaliya/nvim-config.git ~/.config/nvim
```

If `~/.config/nvim` already exists, back it up or move it aside before cloning; do not clone over an existing directory you want to keep.

### 3. First Neovim launch

```sh
nvim
```

On first launch, `lua/core/lazy.lua` bootstraps lazy.nvim, which clones the plugins declared under `lua/plugins/`. Tree-sitter parsers and Mason tools also need to be downloaded, so the first start can take a while and requires network access.

The config asks Mason Tool Installer to install its configured tools on startup. If any are still missing after the first launch, run this inside Neovim and wait for it to finish:

```vim
:MasonToolsInstall
```

Then restart Neovim. If Tree-sitter parser installation was attempted before `tree-sitter-cli` finished installing, the restart lets the parser bootstrap complete.

### 4. Check the setup

Useful commands inside Neovim:

```vim
:Lazy
:Lazy sync
:Mason
:MasonToolsInstall
:checkhealth
:checkhealth mason
:ConformInfo
```

`:Lazy` manages plugins, `:Mason` shows external tools, and `:ConformInfo` shows formatters for the current buffer.

Open a project directory (rather than only an individual file) for the best LSP results. C/C++ projects should provide `compile_commands.json` or `compile_flags.txt` for accurate include paths and compiler options.

## Tools managed by Mason

Mason Tool Installer is configured to manage these packages:

- **Language servers:** `lua-language-server`, `jdtls`, `basedpyright`, `html-lsp`, `css-lsp`, `json-lsp`, `emmet-language-server`, `clangd`
- **Formatters/build tooling:** `stylua`, `tree-sitter-cli`, `ruff`, `prettier`, `clang-format`, `shfmt`

`jdtls` needs a Java 21+ runtime on `PATH`. Native Tree-sitter parsers are built locally, which is why a compiler and `base-devel` are included above.

## Enabled language support

Tree-sitter parsers are configured for C, Lua, Bash, C++, CSS, desktop entry files, Gitignore, HTML, JavaScript, Java, JSON, and Python. LSP support is configured for Lua, Python, HTML, CSS, JSON/JSONC, Java, and C/C++; Emmet is also enabled for supported markup buffers.

Blink completion is **not AI-based**. It combines LSP completions with local buffer and filesystem-path suggestions. JavaScript has buffer/path and applicable Emmet suggestions; a TypeScript language server was intentionally removed and is not installed or enabled.

## Formatting and indentation

- The general editor default is **8-column real tabs**.
- Python uses **8-column spaces**; Gitignore uses spaces so pressing Tab does not insert a literal tab into a pattern.
- Lua uses Stylua with 8-column tabs. C/C++ use the root `.clang-format` file. Java uses `resources/java/eclipse-java-8tab.xml` through JDTLS.
- Prettier is configured to use 8-column tabs for its configured filetypes; Ruff uses 8-column spaces for Python; `shfmt` handles shell files.
- Conform formats on save. Java formatting is supplied by JDTLS; C/C++ use `clang-format`.

The Python indentation width is intentionally 8 to match this setup; the usual Python convention is 4 spaces.

## Optional

- Install and select a Nerd Font in your terminal if you want the file icons from `nvim-web-devicons` to display correctly.
- The system clipboard option is disabled by default. If you enable it in `lua/core/options.lua`, install a clipboard provider for your session (for example `wl-clipboard` on Wayland).
- Install the compiler/build tools required by each project. `clangd` works best with a generated `compile_commands.json`; this config does not build projects for you.
