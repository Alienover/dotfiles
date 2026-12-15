local Cowboy = require("util.cowboy")

---@module 'snacks'

-- Modes, check `:h map-modes` for more detail
-- * normal_mode	 = "n"
-- * insert_mode	 = "i"
-- * visual_mode	 = "v"
-- * visual_block_mode	 = "x"
-- * term_mode		 = "t"
-- * command_mode	 = "c"

-- Increase/decrease indents without losing the selected
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

-- Paste without losing the yanked content
vim.keymap.set("v", "p", '"_dP')

-- Join lines without lossing the cursor position
vim.keymap.set("n", "J", "mzJ`z")

-- Navigate to next/prev and keep the cursor center
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "x", '"_x')

-- `<C-l>` is taken by the tmux/Rex navigation, so the default `CTRL-L` (clear
-- search highlight and multicursors, update diff, redraw) lives here instead
vim.keymap.set("n", "<leader>l", function()
	vim.cmd.nohlsearch()
	vim.cmd.diffupdate()
	vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
	vim.cmd.redraw({ bang = true })
end, { desc = "Clear highlights and multicursors" })

-- Toggling file finder in smart mode with Snacks.picker
vim.keymap.set("n", "<C-p>", Snacks.picker.smart)

-- File browser
vim.keymap.set("n", "<C-f>", "<CMD>Oil --float<CR>", { desc = "Toggle [F]ile browser" })

-- Smart toggling the spell checking
vim.keymap.set("n", "<leader>s", function()
	Snacks.picker.spelling({
		layout = {
			preset = "select",
			layout = {
				relative = "cursor",
				row = 1.01,
				max_width = 40,
				max_height = 13,
			},
		},
	})
end, { desc = "[S]pell Suggestions" })

vim.keymap.set("n", "<leader>S", function()
	vim.o.spell = vim.o.spell == false and true or false
end, { desc = "Toggle [S]pell" })

-- * gd - Go to definition
-- * gf - Go to file
-- Horizontal split wrappers (s)
vim.keymap.set("n", "sgd", ":split | normal gd<CR>", { silent = true })
vim.keymap.set("n", "sgf", ":split | normal gf<CR>", { silent = true })

-- Vertical split wrappers (v)
vim.keymap.set("n", "vgd", ":vsplit | normal gd<CR>", { silent = true })
vim.keymap.set("n", "vgf", ":vsplit | normal gf<CR>", { silent = true })
