vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })

local gitsigns = require("gitsigns")
local async = vim.async

gitsigns.setup({
	attach_to_untracked = true,
})

vim.keymap.set("n", "<leader>gg", gitsigns.preview_hunk_inline, { desc = "Preview hunk" })
vim.keymap.set("n", "<leader>gr", gitsigns.reset_hunk, { desc = "Reset hunk" })
vim.keymap.set("n", "<leader>gb", function()
	gitsigns.blame_line({ full = true })
end, { desc = "Blame line" })
vim.keymap.set("n", "<leader>gd", gitsigns.diffthis, { desc = "Diff file against base" })

vim.api.nvim_create_user_command("Review", function(opts)
	local base = require("review").base(opts, root, mode)
    gitsigns.change_base(base, true, function(err)
        if err then
            return notify(err)
        end

        gitsigns.setqflist("all")
    end)

end, {
	nargs = "?",
	desc = "Review PR, branch, or local changes",
	complete = function(arglead)
		return vim.tbl_filter(function(mode)
			return vim.startswith(mode, arglead)
		end, modes)
	end,
})
