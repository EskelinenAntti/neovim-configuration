vim.keymap.set("t", "<C-[>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
vim.keymap.set("t", "<Esc>", "<Esc>", { desc = "Send Esc to the terminal" })

vim.api.nvim_create_autocmd("TermOpen", {
	callback = function(ev)
		vim.keymap.set("n", "<C-c>", [[i<C-c><C-\><C-n>]], { buffer = ev.buf, desc = "Send Ctrl-C to the terminal" })
		vim.keymap.set("n", "<CR>", [[i<CR><C-\><C-n>]], { buffer = ev.buf, desc = "Send Enter to the terminal" })
	end,
})

vim.api.nvim_create_autocmd("TermClose", {
	callback = function(ev)
		if vim.v.event.status == 0 then
			vim.api.nvim_buf_delete(ev.buf, { force = true })
		end
	end,
})
