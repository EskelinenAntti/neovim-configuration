vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })

local fzfLua = require("fzf-lua")

fzfLua.setup({
	winopts = {
		preview = {
			layout = "vertical",
		},
	},
	keymap = {
		fzf = {
			["alt-a"] = "select-all+accept",
		},
	},
})

fzfLua.register_ui_select()

local function cwd()
	return { vim.uv.cwd() }
end

local function libraries()
	return vim.b.libraries
end

local function directories()
	fzfLua.fzf_exec("fd --type d --hidden --exclude .git", {
		prompt = "Dirs> ",
		actions = {
			enter = fzfLua.actions.file_edit,
		},
	})
end

local function codePicker(action, searchPaths)
	return function()
		action({ search_paths = searchPaths() })
	end
end

local function codePickers(searchPaths, prefix, desc)
	vim.keymap.set("n", prefix .. "f", codePicker(fzfLua.files, searchPaths), { desc = "Find " .. desc .. " files" })
	vim.keymap.set(
		"n",
		prefix .. "/",
		codePicker(fzfLua.live_grep, searchPaths),
		{ desc = "Grep " .. desc .. " files" }
	)
	vim.keymap.set(
		"x",
		prefix .. "/",
		codePicker(fzfLua.grep_visual, searchPaths),
		{ desc = "Grep selection in " .. desc .. " files" }
	)
	vim.keymap.set(
		"n",
		prefix .. "*",
		codePicker(fzfLua.grep_cword, searchPaths),
		{ desc = "Grep word under cursor in " .. desc .. " files" }
	)
end

codePickers(cwd, "<leader>f", "project")
codePickers(libraries, "<leader>l", "library")

vim.keymap.set("n", "<leader>fb", fzfLua.buffers, { desc = "Find buffers" })
vim.keymap.set("n", "<leader>fh", fzfLua.help_tags, { desc = "Find help tags" })
vim.keymap.set("n", "<leader>fx", fzfLua.diagnostics_workspace, { desc = "Diagnostics" })
vim.keymap.set("n", "<leader>fr", fzfLua.resume, { desc = "Resume previous picker" })
vim.keymap.set("n", "<leader>fd", directories, { desc = "Find directories" })
