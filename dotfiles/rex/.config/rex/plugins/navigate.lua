-- Ctrl+h/j/k/l moves between panes, like vim-tmux-navigator. When one of
-- `apps` is in the foreground the key goes through to it, so it can move
-- within its own splits first (nvim calls `rex focus` at the edge, tmux uses
-- vim-tmux-navigator).
local utils = require("utils")

local M = {}

local defaults = {
	apps = { "nvim", "vim", "tmux" },
	keys = { h = "left", j = "down", k = "up", l = "right" },
	modifier = "ctrl",
}

function M.setup(opts)
	opts = opts or {}
	local apps = opts.apps or defaults.apps
	local keys = opts.keys or defaults.keys
	local modifier = opts.modifier or defaults.modifier

	-- An action using rex.client.queue, not a function binding: see the note
	-- on the prefix action in init.lua.
	rex.action({
		name = "navigate",
		title = "Navigate Pane",
		args = { direction = "string", key = "string" },
		run = function(ctx, args)
			if utils.foreground_in(ctx, apps) then
				rex.client.queue("pane.send_key", { key = args.key })
			else
				rex.client.queue("pane.focus", { direction = args.direction })
			end
		end,
	})

	for key, direction in pairs(keys) do
		local chord = modifier .. "+" .. key
		rex.bind(chord, "navigate", { direction = direction, key = chord })
	end
end

return M
