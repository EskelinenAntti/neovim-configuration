vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

-- https://github.com/neovim/nvim-lspconfig/tree/master/lsp
local language_servers = {
	"bashls",
	"cssls",
	"gopls",
	"html",
	"jsonls",
	"emmylua_ls",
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

vim.diagnostic.enable(false)
vim.keymap.set("n", "<leader>dh", function()
	vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Hide diagnostics" })

vim.keymap.set("n", "<leader>dd", function()
	local enabled = vim.diagnostic.config().virtual_lines
	vim.diagnostic.config({ virtual_lines = not enabled and { current_line = true } or false })
end, { desc = "Toggle inline diagnostics" })

vim.keymap.set("n", "<leader>dd", function()
	local enabled = vim.diagnostic.config().virtual_lines
	vim.diagnostic.config({ virtual_lines = not enabled and { current_line = true } or false })
end, { desc = "Toggle inline diagnostics" })

vim.keymap.set("n", "<leader>dq", vim.diagnostic.setqflist, { desc = "Diagnostics to quickfix" })

vim.lsp.enable(language_servers)
