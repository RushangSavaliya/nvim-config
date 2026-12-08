return {
	{
		"stevearc/oil.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		cmd = { "Oil" },
		opts = {
			default_file_explorer = true,
			columns = { "icon" },
			delete_to_trash = true,
			skip_confirm_for_simple_edits = true,
			view_options = {
				show_hidden = true,
			},
			keymaps = {
				["g?"] = "actions.show_help",
				["<C-p>"] = "actions.preview",
				["<C-s>"] = "actions.select",
				["<C-v>"] = { "actions.select", opts = { vertical = true } },
				["<C-t>"] = { "actions.select", opts = { tab = true } },
				["~"] = { "actions.cd", opts = { scope = "tab" } },
				["<leader>od"] = "actions.open_external",
			},
		},
		keys = {
			{ "-", "<cmd>Oil<cr>", desc = "Open Parent Directory" },
		},
	},
}
