local function run(command)
	local result = vim.system(command, { cwd = vim.fn.expand("%:p:h"), text = true }):wait()
	if result.code ~= 0 then
		vim.notify(vim.trim(result.stderr), vim.log.levels.ERROR)
		return
	end
	return vim.trim(result.stdout)
end

vim.keymap.set({ "n", "x" }, "gy", function()
	local first_line, last_line = vim.fn.line("v"), vim.fn.line(".")
	local lines = ("%d-%d"):format(math.min(first_line, last_line), math.max(first_line, last_line))
	local branch = run({ "git", "branch", "--show-current" })
	local url = branch
		and run({ "gh", "browse", vim.fn.expand("%:t") .. ":" .. lines, "--branch", branch, "--no-browser" })
	if url then
		vim.fn.setreg("+", url)
	end
	vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "n", false)
end, { desc = "Copy GitHub URL" })
