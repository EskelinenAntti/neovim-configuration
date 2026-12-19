vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

require("conform").setup({
	format_on_save = {},
	-- https://github.com/stevearc/conform.nvim/tree/master/lua/conform/formatters
	formatters_by_ft = {
		lua = { "stylua" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },
		go = { "gofmt" },
		c = { "clang-format" },
	},
})

vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
