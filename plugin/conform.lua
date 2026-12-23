vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

local format_on_save_filetypes = { "lua", "typescript", "typescriptreact", "go", "c" }

require("conform").setup({
	format_on_save = function(buf)
		if vim.list_contains(format_on_save_filetypes, vim.bo[buf].filetype) then
			return {}
		end
	end,
	-- https://github.com/stevearc/conform.nvim/tree/master/lua/conform/formatters
	formatters_by_ft = {
		lua = { "stylua" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },
		go = { "gofmt" },
		c = { "clang-format" },
		markdown = { "prettier_markdown" },
	},
	formatters = {
		prettier_markdown = { inherit = "prettier", range_args = false },
	},
})

vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
