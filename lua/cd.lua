local function lcd(dir)
	vim.cmd.lcd(dir)
	vim.cmd.pwd()
end

vim.keymap.set("n", "cd%", function()
	lcd(vim.fn.expand("%:p:h"))
end, { desc = "lcd to current buffer's directory" })

vim.keymap.set("n", "cd-", function()
	lcd(vim.fn.expand(vim.bo.filetype == "directory" and "%:p:h:h" or "%:p:h"))
end, { desc = "lcd to the directory - would open" })

vim.keymap.set("n", "cdd", function()
	local root = vim.fs.root(0, ".git")
	if not root then
		vim.notify("Not in a git repo", vim.log.levels.WARN)
		return
	end
	lcd(root)
end, { desc = "lcd to git root" })
