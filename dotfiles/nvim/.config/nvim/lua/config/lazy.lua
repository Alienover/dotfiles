local util = require("util")
local icons = require("util.icons")

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
---@diagnostic disable-next-line: undefined-field
if not vim.uv.fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		lazyrepo,
		lazypath,
	})
end
---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

local found, lazy = pcall(require, "lazy")
if found then
	local sizing = util.get_float_win_sizing()

	lazy.setup({
		spec = {
			{ import = "plugins" },
		},
		defaults = {
			lazy = true,
		},
		install = {
			-- try to load one of these colorschemes when starting an installation during startup
			colorscheme = { "catppuccin-mocha" },
		},
		ui = {
			size = { width = sizing.width, height = sizing.height },
			border = "rounded",
			icons = {
				cmd = icons.get("extended", "command"),
			},
		},
		performance = {
			rtp = {
				-- disable some rtp plugins
				disabled_plugins = {
					"dir", -- oil.nvim owns directory buffers
					"gzip",
					-- "matchit",
					-- "matchparen",
					"netrwPlugin",
					"tarPlugin",
					"tutor",
					"zip",
				},
			},
		},
	})
else
	vim.notify("Failed to initialize lazy.nvim", vim.log.levels.ERROR)
end
