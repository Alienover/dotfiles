-- Helpers shared by init.lua and the plugins.
local M = {}

M.TERMINAL = "com.superlogical.terminal"

-- Whether the focused pane's foreground process is one of `names`
function M.foreground_in(ctx, names)
	local p = rex.block.call(M.TERMINAL, "process", { block_id = ctx.block_id })
	local fg = p and p.foreground
	if fg == nil then
		return false
	end
	for _, name in ipairs(names) do
		if fg.name == name or fg.argv0 == name then
			return true
		end
	end
	return false
end

return M
