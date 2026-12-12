vim.api.nvim_create_autocmd("TermOpen", {
	callback = function()
		vim.cmd.startinsert()
	end,
})

vim.keymap.set("t", "<C-c>", function()
	vim.cmd.stopinsert()
end)

vim.api.nvim_create_autocmd("TermClose", {
	callback = function(ev)
		if vim.v.event.status == 0 then
			vim.api.nvim_buf_delete(ev.buf, { force = true })
		end
	end,
})

vim.api.nvim_create_user_command("Terminal", function(e)
	vim.cmd.tabnew()
	vim.cmd.terminal(e.fargs)
end, {
	nargs = "*",
	desc = "Open terminal in a new tab",
	complete = function(arglead)
		return vim.tbl_filter(function(mode)
			return vim.startswith(mode, arglead)
		end, { "pr", "branch", "local" })
	end,
})
