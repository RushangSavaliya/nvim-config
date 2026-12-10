return {
	cmd = function(dispatchers, config)
		local cmd = { "clangd", "--background-index", "--clang-tidy" }
		local root = config.root_dir

		-- The CMake runner writes its compilation database to <root>/build.
		-- Point clangd there automatically unless the project has its own config.
		if root
			and not vim.uv.fs_stat(root .. "/compile_commands.json")
			and not vim.uv.fs_stat(root .. "/.clangd")
			and vim.uv.fs_stat(root .. "/CMakeLists.txt")
		then
			table.insert(cmd, "--compile-commands-dir=" .. root .. "/build")
		end

		return vim.lsp.rpc.start(cmd, dispatchers, { cwd = config.cmd_cwd or root })
	end,
	init_options = {
		fallbackFlags = { "-std=c++20" },
	},
	filetypes = { "c", "cpp" },
	root_markers = { "compile_commands.json", "compile_flags.txt", ".clangd", "CMakeLists.txt", ".git" },
}
