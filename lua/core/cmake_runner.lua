local M = {}

local runner = {
	buf = nil,
	job = nil,
}

local function close_finished_runner()
	if not runner.buf or not vim.api.nvim_buf_is_valid(runner.buf) then
		runner.buf = nil
		runner.job = nil
		return
	end

	if runner.job and vim.fn.jobwait({ runner.job }, 0)[1] == -1 then
		vim.notify("The current CMake task is still running", vim.log.levels.WARN)
		return false
	end

	for _, win in ipairs(vim.api.nvim_list_wins()) do
		if vim.api.nvim_win_get_buf(win) == runner.buf then
			vim.api.nvim_win_close(win, true)
			break
		end
	end

	if vim.api.nvim_buf_is_valid(runner.buf) then
		vim.api.nvim_buf_delete(runner.buf, { force = true })
	end
	runner.buf = nil
	runner.job = nil
	return true
end

local function project_root()
	local file = vim.api.nvim_buf_get_name(0)
	local start = file ~= "" and vim.fn.fnamemodify(file, ":p:h") or vim.uv.cwd()
	local cmake_file = vim.fs.find("CMakeLists.txt", { path = start, upward = true })[1]
	if not cmake_file then
		vim.notify("No CMakeLists.txt found in this directory or its parents", vim.log.levels.ERROR)
		return nil
	end
	return vim.fs.dirname(cmake_file)
end

local function run_task(root, task, target)
	if vim.fn.executable("cmake") ~= 1 then
		vim.notify("cmake was not found on PATH", vim.log.levels.ERROR)
		return
	end

	local ok, err = pcall(vim.cmd, "write")
	if not ok then
		vim.notify("Could not save the current file: " .. err, vim.log.levels.ERROR)
		return
	end

	if close_finished_runner() == false then
		return
	end

	local build_dir = root .. "/build"
	local quoted_root = vim.fn.shellescape(root)
	local quoted_build = vim.fn.shellescape(build_dir)
	local commands = {
		"set -eu",
		"cmake -S " .. quoted_root .. " -B " .. quoted_build .. " -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -DCMAKE_BUILD_TYPE=Debug",
	}

	if task == "build" then
		commands[#commands + 1] = "cmake --build " .. quoted_build .. " --parallel"
	else
		local quoted_target = vim.fn.shellescape(target)
		commands[#commands + 1] = "cmake --build " .. quoted_build .. " --target " .. quoted_target .. " --parallel"
		commands[#commands + 1] = "binary=$(find " .. quoted_build .. " -type f -name " .. quoted_target .. " -perm -u+x -print -quit)"
		commands[#commands + 1] = 'if [ -z "$binary" ]; then echo "Could not find executable for target: ' .. target:gsub("'", "'\\''") .. '"; exit 1; fi'
		commands[#commands + 1] = 'exec "$binary"'
	end

	vim.cmd("botright 12split")
	runner.buf = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_win_set_buf(0, runner.buf)
	vim.api.nvim_win_set_option(0, "number", false)
	vim.api.nvim_win_set_option(0, "relativenumber", false)
	vim.api.nvim_win_set_option(0, "signcolumn", "no")
	vim.bo[runner.buf].buflisted = false
	vim.bo[runner.buf].bufhidden = "hide"
	runner.job = vim.fn.termopen({ "sh", "-c", table.concat(commands, "\n") }, { cwd = root })

	if runner.job <= 0 then
		vim.notify("Could not start the CMake terminal", vim.log.levels.ERROR)
		runner.job = nil
		return
	end

	vim.cmd("startinsert")
end

function M.build()
	local root = project_root()
	if root then
		run_task(root, "build")
	end
end

function M.run(target)
	local root = project_root()
	if not root then
		return
	end

	target = target and target ~= "" and target or vim.fn.fnamemodify(root, ":t")
	run_task(root, "run", target)
end

return M
