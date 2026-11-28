return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		config = function()
			local wk = require("which-key")

			wk.setup({
				preset = "helix",
				delay = 300,
				triggers = {
					{ "<leader>", mode = { "n", "v" } },
				},
			})
		end,
	},
}
