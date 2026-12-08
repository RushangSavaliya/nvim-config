# Neovim configuration notes

## Purpose and working style

- This repository is the user's personal Neovim configuration at `~/.config/nvim`.
- The user may ask for configuration, management, modifications, or upgrades over time. Treat this file as persistent project context, not as a request to change the config by itself.
- Keep changes focused, explain shortcuts and behavior in plain language, and avoid adding complexity the user has not asked for.
- The user's current C++ workflow is intentionally simple: standalone source files with `main`. They may ask for a more advanced build/run setup later; do not introduce project build systems preemptively.
- Before changing config files under `~/.config/`, follow the applicable Omarchy skill instructions.

## Project conventions

- Neovim 0.11+ config, written in Lua and organized by feature under `lua/core/` and `lua/plugins/`.
- The leader key is Space (`init.lua`). Core keymaps live in `lua/core/keymaps.lua`; terminal helpers live in `lua/core/terminal.lua`.
- Follow nearby style (tabs for indentation) and prefer small, targeted edits. Preserve existing user changes; do not reset or discard work.
- Update `README.md` when a user-facing shortcut or workflow changes.
- For Lua edits, run a headless Lua load/syntax check when practical, then run `git diff --check`.

## Current single-file C++ workflow

- `<Space>r` runs `lua/core/cpp_runner.lua` for an open `.cpp` file.
- It saves the source, compiles with `g++ -std=c++23 -Wall -Wextra`, then runs the program in a terminal split with the source directory as its working directory.
- The executable is temporary and removed after execution. `g++` must be on `PATH`.
- The runner is for standalone files, not a replacement for a project build system. The user explicitly prefers to add a more advanced workflow only when needed.
