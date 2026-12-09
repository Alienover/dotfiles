---@type LazySpec
return {
	{
		"folke/sidekick.nvim",
		dependencies = { "gonstoll/sidekick-rex.nvim" },
		opts = {
			cli = {
				mux = {
					enabled = true,
					-- inside Rex agents become Rex splits beside nvim; elsewhere tmux.
					-- "rex" is only a valid backend once sidekick-rex is set up (in Rex)
					backend = vim.env.REX_BLOCK and "rex" or "tmux",
					create = "split",
				},
			},
			nes = { enabled = false },
		},
		config = function(_, opts)
			-- must come first: it registers the backend and lets sidekick accept "rex"
			require("sidekick-rex").setup()
			require("sidekick").setup(opts)
		end,
		-- stylua: ignore
		keys = {
			{ "<leader>aa", function() require("sidekick.cli").toggle() end, desc = "Sidekick Toggle CLI" },
			{
				"<leader>as",
				function() require("sidekick.cli").select({ filter = { installed = true } }) end,
				desc = "Sidekick Select CLI",
			},
			{
				"<leader>at",
				function()
					-- normal mode: the file; visual: the selection with its location
					local msg = vim.fn.mode() == "n" and "{file}" or "{this}"
					require("sidekick.cli").send({ msg = msg })
				end,
				mode = { "x", "n" },
				desc = "Sidekick Send This",
			},
			{
				"<leader>av",
				function() require("sidekick.cli").send({ msg = "{selection}" }) end,
				mode = { "x" },
				desc = "Sidekick Send Visual Selection",
			},
			{
				"<leader>ap",
				function() require("sidekick.cli").prompt() end,
				mode = { "n", "x" },
				desc = "Sidekick Select Prompt",
			},
			{
				"<leader>af",
				function() require("sidekick.cli").focus() end,
				mode = { "n", "x", "i", "t" },
				desc = "Sidekick Switch Focus",
			},
			{
				"<leader>ac",
				function() require("sidekick.cli").toggle({ name = "claude", focus = true }) end,
				desc = "Sidekick Toggle Claude",
			},
		},
	},
}
