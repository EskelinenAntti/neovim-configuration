vim.g.mapleader = " "
vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "catppuccin",
	callback = function()
		vim.cmd.highlight("Normal guibg=NONE ctermbg=NONE")
	end,
})
vim.cmd.colorscheme("catppuccin")
vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.completeopt = "menuone,noselect,fuzzy,popup"
vim.o.wildoptions = "pum,tagfile,fuzzy"
vim.o.winborder = "rounded"
vim.o.wrap = false
vim.o.swapfile = false
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = -1
vim.o.expandtab = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.list = true
vim.o.listchars = "tab:  ,trail:_,nbsp:+"
vim.o.jumpoptions = "stack"

vim.keymap.set({ "n", "x" }, "<leader>y", '"+y')
vim.keymap.set({ "n", "x" }, "<leader>p", '"+p')
vim.keymap.set("n", "-", "<Plug>(nvim-dir-up)")
vim.keymap.set("n", "gd", "<C-]>")
vim.keymap.set("n", "<C-]>", "gd")

require("vim._core.ui2").enable()
