local map = vim.keymap.set
local terminal = require("core.terminal")
local cpp_runner = require("core.cpp_runner")
local cmake_runner = require("core.cmake_runner")

-- Better defaults -----------------------------------------------------
map("n", "Y", "y$", { desc = "Yank to end of line" })
map("n", "n", "nzzzv", { desc = "Next search result" })
map("n", "N", "Nzzzv", { desc = "Previous search result" })
map("n", "*", "*zz", { desc = "Search word under cursor" })
map("n", "#", "#zz", { desc = "Search word under cursor backwards" })

-- Insert mode: fast escape
map("i", "jj", "<Esc>", { desc = "Escape insert mode" })
map("i", "jk", "<Esc>", { desc = "Escape insert mode" })

-- Move selections up/down
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to bottom window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to top window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase window width" })

-- Window management
map("n", "<leader>wv", "<cmd>vsplit<cr>", { desc = "Vertical split" })
map("n", "<leader>ws", "<cmd>split<cr>", { desc = "Horizontal split" })
map("n", "<leader>wq", "<cmd>close<cr>", { desc = "Close window" })
map("n", "<leader>w=", "<cmd>wincmd =<cr>", { desc = "Equalize window sizes" })

-- Buffer navigation
map("n", "[b", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("n", "]b", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Delete buffer" })

-- Search
map("n", "<leader>hh", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- Quickfix
map("n", "[q", "<cmd>cprevious<cr>", { desc = "Previous quickfix entry" })
map("n", "]q", "<cmd>cnext<cr>", { desc = "Next quickfix entry" })

-- Find
map("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "Find Files" })
map("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>", { desc = "Live Grep" })
map("n", "<leader>fw", "<cmd>FzfLua grep_cword<cr>", { desc = "Grep Word Under Cursor" })
map("v", "<leader>fW", "<cmd>FzfLua grep_visual<cr>", { desc = "Grep Visual Selection" })
map("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "Buffers" })
map("n", "<leader>fr", "<cmd>FzfLua oldfiles<cr>", { desc = "Recent Files" })
map("n", "<leader>fR", "<cmd>FzfLua resume<cr>", { desc = "Resume Last Search" })

-- Pickers: editor objects
map("n", "<leader>fl", "<cmd>FzfLua blines<cr>", { desc = "Search Buffer Lines" })
map("n", "<leader>fq", "<cmd>FzfLua quickfix<cr>", { desc = "Quickfix List" })
map("n", "<leader>fh", "<cmd>FzfLua helptags<cr>", { desc = "Help Tags" })
map("n", "<leader>fk", "<cmd>FzfLua keymaps<cr>", { desc = "Keymaps" })
map("n", "<leader>fc", "<cmd>FzfLua commands<cr>", { desc = "Commands" })
map("n", "<leader>f:", "<cmd>FzfLua command_history<cr>", { desc = "Command History" })
map("n", "<leader>fm", "<cmd>FzfLua marks<cr>", { desc = "Marks" })

-- Git
map("n", "<leader>gc", "<cmd>FzfLua git_commits<cr>", { desc = "Git Commits" })
map("n", "<leader>gb", "<cmd>FzfLua git_bcommits<cr>", { desc = "Git Buffer Commits" })
map("n", "<leader>gS", "<cmd>FzfLua git_status<cr>", { desc = "Git Status" })

-- Terminal
map("n", "<leader>tt", terminal.toggle_split, { desc = "Toggle Terminal (split)" })
map("n", "<leader>tf", terminal.toggle_float, { desc = "Toggle Terminal (float)" })
map("n", "<leader>r", cpp_runner.run, { desc = "Compile and Run C++ File" })
map("n", "<leader>mb", cmake_runner.build, { desc = "Build CMake Project" })
map("n", "<leader>mr", cmake_runner.run, { desc = "Build and Run CMake Target" })

vim.api.nvim_create_user_command("CMakeBuild", cmake_runner.build, {
	desc = "Configure and build the current CMake project",
})
vim.api.nvim_create_user_command("CMakeRun", function(args)
	cmake_runner.run(args.args)
end, {
	desc = "Build and run a CMake executable target",
	nargs = "?",
})

-- Terminal mode
map("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit Terminal Mode" })
