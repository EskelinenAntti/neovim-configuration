vim.pack.add({
	"https://github.com/rebelot/kanagawa.nvim",
})

---@diagnostic disable-next-line: missing-fields, param-type-mismatch
require("kanagawa").setup({
	colors = {
		theme = {
			all = {
				ui = { bg_gutter = "none" },
			},
		},
	},
})
vim.cmd.colorscheme("kanagawa-dragon")
