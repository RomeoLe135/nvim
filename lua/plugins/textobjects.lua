return {
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		config = function()
			require("nvim-treesitter-textobjects").setup({
				move = {
					set_jumps = true,
				},
				select = {
					lookahead = true,
				},
			})

			require("config.textobjects")
		end,
	},
}
