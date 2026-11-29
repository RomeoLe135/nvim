return {
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-mini/mini.nvim",
		},
		opts = {
			enabled = true,
			render_modes = { "n", "c", "t" },
			heading = {
				enabled = true,
				sign = false,
				backgrounds = {},
				foregrounds = {
					"RenderMarkdownH1",
					"RenderMarkdownH2",
					"RenderMarkdownH3",
					"RenderMarkdownH4",
					"RenderMarkdownH5",
					"RenderMarkdownH6",
				},
			},

			code = {
				enabled = true,
				style = "full",
				border = "thin",
			},

			bullet = {
				enabled = true,
				icons = { "●", "○", "◆", "◇" },
			},

			checkbox = {
				enabled = true,
				unchecked = {
					icon = "󰄱 ",
				},
				checked = {
					icon = "󰱒 ",
				},
			},

			pipe_table = {
				enabled = true,
				style = "full",
			},
		},
	},
}
