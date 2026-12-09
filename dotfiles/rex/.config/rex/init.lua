local utils = require("utils")

-- Go to the Nth tab of the current session. client.tab.goto counts tabs
-- across every session, and the app keeps its own selected tab, so ask it
-- to show the window rather than focusing it on the server.
rex.action({
	name = "tab_goto",
	title = "Go to Tab in Session",
	args = { index = "integer" },
	run = function(ctx, args)
		local view, err = rex.session.view({})
		if err ~= nil then
			error(err, 0)
		end
		local window = (view.windows or {})[args.index]
		if window == nil then
			return
		end
		rex.client.queue("session.select", { session_id = ctx.session_id, window_id = window.window_id })
	end,
})

require("plugins.navigate").setup()
require("plugins.session_rename").setup()
require("plugins.url_pick").setup()
rex.bind("ctrl+shift+o", "url_open") -- like Alacritty's hints

rex.mode("prefix", { exclusive = true })
-- Ctrl+B is a tmux-style prefix outside tmux. Inside tmux it goes straight
-- through, so tmux keeps its own prefix. This is an action, not a function
-- binding, because rex.client.perform from a key function waits on the very
-- client that is waiting on the key, and freezes the UI. rex.client.queue
-- runs after the action returns.
rex.action({
	name = "prefix",
	title = "Ctrl-B Prefix",
	run = function(ctx)
		if utils.foreground_in(ctx, { "tmux" }) then
			rex.client.queue("pane.send_key", { key = "ctrl+b" })
		else
			rex.client.queue("client.mode.enter", { name = "prefix", once = true })
		end
	end,
})
rex.bind("ctrl+b", "prefix")
rex.bind("prefix/ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- tmux defaults
rex.bind("prefix/shift+5", "pane.split", { direction = "right" }) -- %
rex.bind("prefix/shift+'", "pane.split", { direction = "down" }) -- "
rex.bind("prefix/c", "client.tab.new")
rex.bind("prefix/shift+4", "session_rename") -- $
rex.bind("prefix/[", "pane.copy_mode.enter")
for i = 1, 9 do
	rex.bind("prefix/" .. i, "tab_goto", { index = i })
end
