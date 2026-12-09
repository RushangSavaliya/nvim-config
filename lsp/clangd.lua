return {
	cmd = { "clangd", "--background-index", "--clang-tidy" },
	init_options = {
		fallbackFlags = { "-std=c++23" },
	},
	filetypes = { "c", "cpp" },
	root_markers = { "compile_commands.json", "compile_flags.txt", ".clangd", "CMakeLists.txt", ".git" },
}
