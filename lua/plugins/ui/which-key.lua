return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "helix",
			delay = 300,
			spec = {
				{ "<leader>c", group = "Code / LSP" },
				{ "<leader>f", group = "Find / Search" },
				{ "<leader>g", group = "Git" },
				{ "<leader>m", group = "Build" },
				{ "<leader>t", group = "Terminal" },
				{ "<leader>w", group = "Windows" },
			},
		},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer-local keymaps",
			},
		},
	},
}
