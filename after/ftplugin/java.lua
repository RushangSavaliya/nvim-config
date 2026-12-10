-- Match JDTLS's Java8Tabs formatter profile.
vim.opt_local.expandtab = false
vim.opt_local.tabstop = 8
vim.opt_local.shiftwidth = 8
vim.opt_local.softtabstop = 0

-- JDTLS needs a separate data directory per project; sharing one workspace
-- causes project indexes and settings to collide. Use nvim-jdtls' attach helper
-- so the workspace can be derived from this Java buffer's project root.
local markers = {
	"mvnw",
	"gradlew",
	"pom.xml",
	"build.gradle",
	"build.gradle.kts",
	"settings.gradle",
	"settings.gradle.kts",
	".git",
}
local root_dir = vim.fs.root(0, markers)
	or vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":p:h")
local project_name = vim.fn.fnamemodify(root_dir, ":t")
local project_hash = vim.fn.sha256(root_dir):sub(1, 8)
local workspace_dir = vim.fn.stdpath("cache")
	.. "/jdtls/workspace/"
	.. project_name
	.. "-"
	.. project_hash
vim.fn.mkdir(workspace_dir, "p")

local jdtls_executable = vim.fn.exepath("jdtls")
local jdtls_cmd = {
	jdtls_executable ~= "" and jdtls_executable or "jdtls",
	"-data",
	workspace_dir,
	"--jvm-arg=-Xmx4G",
	"--jvm-arg=-Djava.import.generatesMetadataFilesAtProjectRoot=false",
}

-- Lombok support via the jar shipped with the Mason jdtls package.
local lombok_jar = vim.fn.stdpath("data") .. "/mason/packages/jdtls/lombok.jar"
if vim.fn.filereadable(lombok_jar) == 1 then
	table.insert(jdtls_cmd, "--jvm-arg=-javaagent:" .. lombok_jar)
end

require("jdtls").start_or_attach({
	cmd = jdtls_cmd,
	root_dir = root_dir,
	init_options = { bundles = {} },
	settings = {
		java = {
			format = {
				enabled = true,
				settings = {
					url = "file://" .. vim.fn.stdpath("config") .. "/resources/java/eclipse-java-8tab.xml",
					profile = "Java8Tabs",
				},
			},
		},
	},
})
