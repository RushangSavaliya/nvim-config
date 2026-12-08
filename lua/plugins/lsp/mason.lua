return {
	{
		"mason-org/mason.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			ui = {
				border = "single",
			},
		},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		event = "VeryLazy",
		opts = {
			ensure_installed = {
				-- LSP servers
				"lua-language-server",
				"jdtls",
				"basedpyright",
				"html-lsp",
				"css-lsp",
				"json-lsp",
				"emmet-language-server",
				"clangd",
				-- Formatters
				"stylua",
				-- Treesitter CLI (used by nvim-treesitter to build parsers)
				"tree-sitter-cli",
				"ruff",
				"prettier",
				"clang-format",
				"shfmt",
			},
			auto_update = false,
			run_on_start = true,
		},
	},
}
