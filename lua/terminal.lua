vim.keymap.set("t", "<C-c>", function()
	vim.cmd.stopinsert()
end)

local function terminal(e)
	vim.cmd.tabnew()
	vim.cmd.terminal(e.fargs)
end

vim.api.nvim_create_user_command("Terminal", terminal, { nargs = "*", complete = "shellcmd" })
vim.api.nvim_create_user_command("T", terminal, { nargs = "*", complete = "shellcmd" })

vim.api.nvim_create_autocmd("TermOpen", {
	callback = function()
		vim.cmd.startinsert()
	end,
})

vim.api.nvim_create_autocmd("TermClose", {
	callback = function(ev)
		if vim.v.event.status == 0 then
			vim.api.nvim_buf_delete(ev.buf, { force = true })
		end
	end,
})
