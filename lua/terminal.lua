vim.api.nvim_create_autocmd("TermOpen", {
	callback = function()
		vim.cmd.startinsert()
	end,
})

vim.keymap.set("t", "<C-d>", function()
	vim.cmd.stopinsert()
end)

vim.api.nvim_create_autocmd("TermClose", {
	callback = function(ev)
		if vim.v.event.status == 0 then
			vim.api.nvim_buf_delete(ev.buf, { force = true })
		end
	end,
})
