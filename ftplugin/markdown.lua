vim.cmd.setlocal("wrap")

vim.api.nvim_buf_create_user_command(0, "Table", "<line1>,<line2>!sed 's/|/~|/g' | column -t -s '~'", { range = true })
