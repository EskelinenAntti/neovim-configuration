local function run(root, command)
	return vim.trim(vim.system(command, { cwd = root, text = true }):wait().stdout)
end

local function repo(root)
	return run(root, { "gh", "repo", "view", "--json", "url", "-q", ".url" })
end

local function branch(root)
	return run(root, { "git", "branch", "--show-current" })
end

local function file(root)
	return vim.fs.relpath(root, vim.fn.expand("%:p"))
end

local function line_range(first_line, last_line)
	last_line = last_line or first_line
	first_line, last_line = math.min(first_line, last_line), math.max(first_line, last_line)
	local range = ("#L%d"):format(first_line)
	if first_line ~= last_line then
		range = ("%s-L%d"):format(range, last_line)
	end
	return range
end

local function copy_github_url(first_line, last_line)
	local root = vim.fs.root(0, ".git")
	if not root then
		vim.notify("Not in a git repo", vim.log.levels.WARN)
		return
	end
	local url = ("%s/blob/%s/%s%s"):format(repo(root), branch(root), file(root), line_range(first_line, last_line))
	return vim.fn.setreg("+", url)
end

vim.keymap.set("n", "gy", function()
	local current_line = vim.fn.line(".")
	vim.schedule(function()
		copy_github_url(current_line)
	end)
end, { desc = "Copy GitHub URL" })

vim.keymap.set("x", "gy", function()
	local first_line, last_line = vim.fn.line("v"), vim.fn.line(".")
	vim.schedule(function()
		copy_github_url(first_line, last_line)
	end)
	vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "n", false)
end, { desc = "Copy GitHub URL" })
