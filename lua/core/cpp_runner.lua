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
		vim.notify("The current C++ program is still running", vim.log.levels.WARN)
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

function M.run()
	local source = vim.api.nvim_buf_get_name(0)
	if source == "" or not source:match("%.[cC][pP][pP]$") then
		vim.notify("Open a .cpp file to run it", vim.log.levels.ERROR)
		return
	end

	if vim.fn.executable("g++") ~= 1 then
		vim.notify("g++ was not found on PATH", vim.log.levels.ERROR)
		return
	end

	local ok, err = pcall(vim.cmd, "write")
	if not ok then
		vim.notify("Could not save the C++ file: " .. err, vim.log.levels.ERROR)
		return
	end

	if close_finished_runner() == false then
		return
	end

	local output = vim.fn.tempname()
	local quoted_source = vim.fn.shellescape(source)
	local quoted_output = vim.fn.shellescape(output)
	local command = table.concat({
		"g++ -std=c++20 -Wall -Wextra -fdiagnostics-color=always -fmax-errors=1 -ftemplate-backtrace-limit=2 " .. quoted_source .. " -o " .. quoted_output .. " && " .. quoted_output,
		"status=$?; rm -f " .. quoted_output .. "; exit $status",
	}, "\n")

	vim.cmd("botright 12split")
	runner.buf = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_win_set_buf(0, runner.buf)
	vim.api.nvim_win_set_option(0, "number", false)
	vim.api.nvim_win_set_option(0, "relativenumber", false)
	vim.api.nvim_win_set_option(0, "signcolumn", "no")
	vim.bo[runner.buf].buflisted = false
	vim.bo[runner.buf].bufhidden = "hide"
	runner.job = vim.fn.termopen({ "sh", "-c", command }, {
		cwd = vim.fn.fnamemodify(source, ":p:h"),
	})

	if runner.job <= 0 then
		vim.notify("Could not start the C++ compile/run terminal", vim.log.levels.ERROR)
		runner.job = nil
		return
	end

	vim.cmd("startinsert")
end

return M
