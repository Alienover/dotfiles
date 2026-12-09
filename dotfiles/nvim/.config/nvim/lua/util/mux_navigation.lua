-- Seamless Ctrl+h/j/k/l between nvim splits and Rex panes.
-- Moves between nvim windows first; at the edge Rex focuses the
-- neighbouring pane (dotfiles/rex/.config/rex/plugins/navigate.lua).
local M = {}

local directions = { h = "left", j = "down", k = "up", l = "right" }

-- Not inside tmux, which has its own navigator.
function M.enabled()
	return vim.env.TMUX == nil and vim.env.REX_BLOCK ~= nil
end

-- Move to the nvim window in that direction: "moved", or "edge" when there's
-- none (or window commands aren't allowed here, as in the command-line window).
---@param key "h"|"j"|"k"|"l"
---@return "moved"|"edge"
function M.move(key)
	local win = vim.api.nvim_get_current_win()
	pcall(vim.cmd.wincmd, key)
	return vim.api.nvim_get_current_win() ~= win and "moved" or "edge"
end

-- The key mapping: Rex sends the key to nvim, and nvim asks Rex to move at
-- its edge.
---@param key "h"|"j"|"k"|"l"
function M.navigate(key)
	if M.move(key) == "edge" and M.enabled() and vim.fn.executable("rex") == 1 then
		vim.system({ "rex", "focus", "-s", vim.env.REX_BLOCK, directions[key] }, { text = true }, function(r)
			if r.code ~= 0 then
				vim.schedule(function()
					vim.notify("rex focus failed: " .. vim.trim(r.stderr or ""), vim.log.levels.WARN)
				end)
			end
		end)
	end
end

return M
