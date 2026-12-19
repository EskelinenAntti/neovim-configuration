vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "catppuccin",
	callback = function()
		vim.cmd.highlight("Normal guibg=NONE ctermbg=NONE")
	end,
})

vim.cmd.colorscheme("catppuccin")
