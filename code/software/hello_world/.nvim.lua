local vim = vim
local api = vim.api
-- local g = vim.g
local add_mark = require("user.global-marks").add
add_mark("A", "./hello_world.asm", 10)

vim.api.nvim_create_autocmd({ "FileType" }, {
	pattern = { "qf" },
	callback = function()
		vim.keymap.set("n", "<cr>", "<cr>", { noremap = true })
	end,
})

-- vim.keymap.set("n", "<cr>", function()
-- 	return ':wa|silent call VimuxRunCommand("clear; clang++ -o main '
-- 		.. api.nvim_buf_get_name(0)
-- 		.. ' && ./main; rm -f ./main")<cr>'
-- end, { noremap = true, silent = true, expr = true })

api.nvim_set_keymap(
	"n",
	"<cr>",
	":wa|silent !tmux send-keys -t :1.2 'make run' C-m<CR>",
	{ noremap = true, silent = true }
)
-- api.nvim_set_keymap("n", "<cr>", ":wa|silent call VimuxRunCommand('make send')<cr>", { noremap = true, silent = true })

api.nvim_set_keymap(
	"n",
	"<leader>r",
	":wa|silent call VimuxRunCommand('make upload')<cr>",
	{ noremap = true, silent = true }
)

-- Compile and run current file
-- vim.keymap.set("n", "<cr>", function()
-- 	return ':wa|silent call VimuxRunCommand("clang++ -o main ' .. vim.api.nvim_buf_get_name(0) .. ' && ./main")<cr>'
-- end, { noremap = true, silent = true, expr = true })
