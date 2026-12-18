vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

-- https://github.com/neovim/nvim-lspconfig/tree/master/lsp
local language_servers = {
	"bashls",
	"cssls",
	"gopls",
	"html",
	"jsonls",
	"lua_ls",
	"pyright",
	"tailwindcss",
	"ts_ls",
	"yamlls",
	"metals",
	"ruby_lsp",
	"kotlin_lsp",
}

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = assert(vim.lsp.get_client_by_id(args.data.client_id))

		if client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
		end
	end,
})

vim.keymap.set("n", "gbi", vim.diagnostic.open_float, { desc = "Preview diagnostics inline" })
vim.keymap.set("n", "gba", vim.diagnostic.setqflist, { desc = "List all diagnostics" })

vim.lsp.config("metals", {
	settings = {
		metals = {
			autoImportBuilds = "all",
		},
	},
})

vim.lsp.config("kotlin_lsp", {
	cmd = { "kotlin-lsp", "--stdio" },
})

vim.lsp.enable(language_servers)
