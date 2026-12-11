# Neovim config

A modular Neovim setup for **Neovim 0.11+** with LSP, completion, formatting, Tree-sitter, and a one-key runner for standalone C++ files.

## TL;DR

| Do this | Shortcut / command |
| --- | --- |
| Run the current standalone `.cpp` file | **`<Space>r`** |
| Build a CMake project | **`<Space>mb`** |
| Build and run a CMake target | **`<Space>mr`** |
| Toggle terminal split / float | `<Space>tt` / `<Space>tf` |
| Find files / search text | `<Space>ff` / `<Space>fg` |
| Format current file | `<Space>cf` |
| Show available shortcuts | Press **Space**, then pause briefly |
| Show buffer-specific shortcuts | `<Space>?` |

**Leader key:** Space. Pause after Space to browse grouped shortcuts; press `<Space>?` to show only shortcuts local to the current buffer.

## All configured keybindings

`<leader>` means Space. LSP mappings appear only when a language server is attached; Java and Git mappings are also buffer-specific. The plugin sections list this config's custom mappings; plugin defaults remain available too.

<details>
<summary>General editing and navigation</summary>

| Mode | Key | Action |
| --- | --- | --- |
| Normal | `Y` | Yank to end of line |
| Normal | `n` / `N` | Next / previous search result, centered |
| Normal | `*` / `#` | Search word under cursor forward / backward |
| Insert | `jj` / `jk` | Escape to Normal mode |
| Visual | `J` / `K` | Move selection down / up |
| Normal | `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Move to left / bottom / top / right window |
| Normal | `<C-Up>` / `<C-Down>` | Increase / decrease window height |
| Normal | `<C-Left>` / `<C-Right>` | Decrease / increase window width |
| Normal | `<leader>wv` / `<leader>ws` | Vertical / horizontal split |
| Normal | `<leader>wq` | Close current window |
| Normal | `<leader>w=` | Equalize window sizes |
| Normal | `[b` / `]b` | Previous / next buffer |
| Normal | `<leader>bd` | Delete current buffer |
| Normal | `<leader>?` | Show buffer-local shortcuts in Which-key |
| Normal | `<leader>hh` | Clear search highlight |
| Normal | `[q` / `]q` | Previous / next quickfix entry |

</details>

<details>
<summary>Find, search, and Git</summary>

| Mode | Key | Action |
| --- | --- | --- |
| Normal | `<leader>ff` | Find files |
| Normal | `<leader>fg` | Search text in files |
| Normal | `<leader>fw` | Search word under cursor across files |
| Visual | `<leader>fW` | Search selected text across files |
| Normal | `<leader>fb` | Find buffers |
| Normal | `<leader>fr` | Recent files |
| Normal | `<leader>fR` | Resume last picker |
| Normal | `<leader>fl` | Search lines in current buffer |
| Normal | `<leader>fq` | Quickfix list |
| Normal | `<leader>fh` | Help tags |
| Normal | `<leader>fk` | Browse keymaps |
| Normal | `<leader>fc` | Browse commands |
| Normal | `<leader>f:` | Command history |
| Normal | `<leader>fm` | Browse marks |
| Normal | `<leader>gc` | Git commits |
| Normal | `<leader>gb` | Git commits for current file |
| Normal | `<leader>gS` | Git status |
| Normal, Git buffer | `]c` / `[c` | Next / previous changed hunk |
| Normal, Git buffer | `<leader>gp` | Preview hunk |
| Normal, Git buffer | `<leader>gs` | Stage hunk |
| Normal, Git buffer | `<leader>gu` | Unstage hunk |
| Normal, Git buffer | `<leader>gr` | Reset hunk |
| Normal, Git buffer | `<leader>gd` | Diff current file |

</details>

<details>
<summary>Terminal, scrolling, and file browser</summary>

| Mode | Key | Action |
| --- | --- | --- |
| Normal | `<leader>tt` / `<leader>tf` | Toggle terminal split / float |
| Normal | `<leader>r` | Compile and run current standalone `.cpp` file |
| Normal | `<leader>mb` | Configure and build the current CMake project |
| Normal | `<leader>mr` | Configure, build, and run a CMake executable target |
| Terminal | `<Esc>` | Leave Terminal mode |
| Normal, terminal buffer | `q` | Close terminal window |
| Normal | `<C-u>` / `<C-d>` | Smooth half-page scroll up / down; center cursor |
| Visual | `<C-u>` / `<C-d>` | Smooth half-page scroll up / down |
| Normal, Visual | `<C-b>` / `<C-f>` | Smooth full-page scroll up / down |
| File browser | `-` | Open parent directory |
| Oil | `g?` | Show Oil help |
| Oil | `<C-p>` | Preview entry |
| Oil | `<C-s>` | Open entry |
| Oil | `<C-v>` | Open entry in vertical split |
| Oil | `<C-t>` | Open entry in new tab |
| Oil | `~` | Change directory for current tab |
| Oil | `<leader>od` | Open entry externally |

</details>

<details>
<summary>LSP and Java</summary>

These are available only in buffers with the matching language server attached.

| Mode | Key | Action |
| --- | --- | --- |
| Normal | `gd` / `gD` | Go to definition / declaration |
| Normal | `gi` | Go to implementation |
| Normal | `gr` | Find references |
| Normal | `K` | Hover documentation |
| Normal | `<leader>rn` | Rename symbol |
| Normal, Visual | `<leader>ca` | Show/apply LSP code actions and suggested fixes (e.g. clangd's `std::println` fix) |
| Normal | `<leader>cf` | Format buffer |
| Normal | `<leader>cs` | Document symbols |
| Normal | `<leader>cS` | Workspace symbols |
| Normal | `<leader>cd` | Diagnostics in document |
| Normal | `<leader>cD` | Diagnostics in workspace |
| Normal | `<leader>D` | Show diagnostic on current line |
| Normal | `[d` / `]d` | Previous / next diagnostic |
| Normal | `<leader>ui` | Toggle inlay hints |
| Normal, Java | `<A-o>` | Organize imports |

</details>

## Install

On Arch Linux:

```sh
sudo pacman -S --needed neovim git base-devel curl wget unzip tar gzip nodejs npm jdk-openjdk fzf ripgrep fd
```

Then start Neovim. Plugins are installed on first launch. If Mason tools are missing, run:

```vim
:MasonToolsInstall
```

Restart Neovim when it finishes. Check setup with `:checkhealth`.

> Requires Neovim 0.11 or newer. Java support needs Java 25+ on `PATH` for the current JDTLS release.

## Run a single C++ file

1. Open a `.cpp` file with a `main()` function.
2. Press **`<Space>r`**.

It saves the file, compiles with `g++ -std=c++20 -Wall -Wextra`, and runs in a terminal split. Compiler errors use color, stop after one primary error, and limit long template backtraces. The run directory is the source file's folder; the temporary executable is removed afterward. Press `Ctrl-w k` to return to the code. This standalone workflow targets C++20, so C++23 features such as `std::print` and `std::println` are unavailable.

**Needs:** `g++` on `PATH` (provided by Arch's `base-devel`). This runner is for standalone files, not multi-file projects.

## Qt / CMake C++ projects

Open any source file inside a project containing `CMakeLists.txt`:

- **`<Space>mb`** or `:CMakeBuild` configures into `build/` and builds the project.
- **`<Space>mr`** or `:CMakeRun [target]` configures, builds, and runs an executable. With no target argument, it uses the project directory name; pass the CMake executable target when its name differs, e.g. `:CMakeRun my_app`.

The runner enables CMake's `compile_commands.json` export. After the first **`<Space>mb`** build, clangd automatically uses `build/compile_commands.json` for CMake projects that do not have a project-level `.clangd` file. This gives it Qt include paths and compile flags. If your project already has a `.clangd`, add (or merge) this setting so clangd can find the database:

```yaml
CompileFlags:
  CompilationDatabase: build
```

If clangd was already running before the first build, restart it with `:lsp restart clangd` after building (or restart Neovim).

A minimal Qt 6 Widgets CMake setup looks like this:

```cmake
cmake_minimum_required(VERSION 3.21)
project(my_app LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Widgets)
qt_standard_project_setup()

qt_add_executable(my_app
    main.cpp
)
target_link_libraries(my_app PRIVATE Qt6::Widgets)
```

On Arch, the Qt Widgets development files come from `qt6-base`; `cmake`, `clangd`, and a C++ compiler are also required. The CMake runner uses the default generator and keeps the existing `<Space>r` standalone-file workflow unchanged.

## Qt Designer `.ui` files

Neovim opens `.ui` files as XML, with XML Tree-sitter highlighting. This provides a text-editing workflow for Qt Designer files; it does not provide the visual Designer interface.

## JSON `.info` files

Files ending in `.info` are treated as JSON, matching the game metadata manifest format provided. They get JSON syntax highlighting, Tree-sitter highlighting, and the same Prettier formatting as `.json` files. This is a local extension mapping; other `.info` formats may need a different filetype.

## qmake project files

Neovim recognizes `.pro` and `.pri` as qmake files, with lightweight syntax highlighting and 4-space indentation. qmake files do not get an LSP or a dedicated build/run key; use qmake's own build workflow for those projects. This overrides Neovim's default IDL detection for `.pro` files.

## What's included

- **Languages:** C/C++, Lua, Bash, CSS, HTML, XML/Qt Designer, JavaScript, Java, JSON, Python, qmake
- **LSP:** clangd, Lua, Python, HTML/CSS, JSON, Java, Emmet
- **Completion:** Blink (LSP, buffer, and path suggestions; not AI)
- **Formatting:** Conform, clang-format, Stylua, Ruff, Prettier, shfmt
- **Search:** Fzf-Lua, ripgrep, fd

Mason manages the language servers and formatters listed in `lua/core/lsp.lua` and `lua/plugins/lsp/mason.lua`.

## Config map

```text
init.lua                 Entry point and leader key
lua/core/                Options, keymaps, terminal, LSP, autocmds, C++ runners
lua/plugins/             Plugin settings
lsp/                     Language-server definitions
after/ftplugin/          Per-language settings
.clang-format            C/C++ formatting style
resources/java/          Java formatter profile
```

## Style notes

- Default indentation is **8-column tabs**; filetypes may override it.
- C/C++ formatting uses `.clang-format`; formatting runs on save.
- C/C++ project LSP works best with `compile_commands.json` or `compile_flags.txt`.
