return {
	{
		"ibhagwan/fzf-lua",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		-- Load on first `:FzfLua` command or keymap press
		cmd = "FzfLua",
		opts = function()
			local actions = require("fzf-lua.actions")

			return {
				-- Theme fzf with the active Neovim colorscheme
				fzf_colors = true,

				-- Route vim.ui.select (e.g. LSP code actions) through fzf-lua
				ui_select = {},

				winopts = {
					height = 0.85,
					width = 0.80,
					row = 0.35,
					col = 0.50,
					border = "rounded",
					backdrop = 60,
					preview = {
						border = "rounded",
						hidden = false,
						vertical = "down:45%",
						horizontal = "right:60%",
						layout = "flex",
					},
				},

				files = {
					hidden = true,
					follow = false,
					no_ignore = false,
					previewer = true,
				},

				grep = {
					hidden = true,
					follow = false,
					no_ignore = false,
				},

				actions = {
					files = {
						["enter"] = actions.file_edit,
						["ctrl-q"] = actions.file_sel_to_qf,
					},
					grep = {
						["enter"] = actions.file_edit,
						["ctrl-q"] = actions.file_sel_to_qf,
					},
				},
			}
		end,
	},
}
