# Neovim configuration notes

## Purpose and working style

- This repository is the user's personal Neovim configuration at `~/.config/nvim`.
- The user may ask for configuration, management, modifications, or upgrades over time. Treat this file as persistent project context, not as a request to change the config by itself.
- Keep changes focused, explain shortcuts and behavior in plain language, and avoid adding complexity the user has not asked for.
- Keep this file current as user-facing workflows, plugins, and config conventions change.
- The C++ workflow supports both standalone source files with `main` and CMake projects; keep these workflows distinct and don't add further build complexity without being asked.
- Before changing config files under `~/.config/`, follow the applicable Omarchy skill instructions.

## Project conventions

- Neovim 0.11+ config, written in Lua and organized by feature under `lua/core/` and `lua/plugins/`.
- The leader key is Space (`init.lua`). Core keymaps live in `lua/core/keymaps.lua`; terminal helpers live in `lua/core/terminal.lua`.
- Which-key is configured in `lua/plugins/ui/which-key.lua` with grouped leader menus; pausing briefly after Space shows available mappings, and `<leader>?` shows buffer-local mappings. Keep group labels aligned with `lua/core/keymaps.lua` and give custom mappings descriptions.
- Follow nearby style (tabs for indentation) and prefer small, targeted edits. Preserve existing user changes; do not reset or discard work.
- Update `README.md` when a user-facing shortcut or workflow changes.
- For Lua edits, run a headless Lua load/syntax check when practical, then run `git diff --check`.

## Current single-file C++ workflow

- `<Space>r` runs `lua/core/cpp_runner.lua` for an open `.cpp` file.
- It saves the source, compiles with `g++ -std=c++20 -Wall -Wextra`, with colored diagnostics, one primary error, and a short template backtrace, then runs the program in a terminal split with the source directory as its working directory.
- The executable is temporary and removed after execution. `g++` must be on `PATH`.
- The runner is for standalone files, not a replacement for the CMake workflow.

## Current CMake project workflow

- `<Space>mb` runs `lua/core/cmake_runner.lua` to find the nearest parent `CMakeLists.txt`, configure into `build/`, and build the project.
- `<Space>mr` configures/builds and runs a target; without an argument, the target defaults to the project directory name. `:CMakeRun [target]` accepts an optional target name.
- The CMake runner exports `compile_commands.json` and uses a Debug build. Keep its behavior separate from the standalone `<Space>r` runner.
