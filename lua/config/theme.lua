--local theme = "gruvbox"
local theme = "catppuccin-mocha"

if theme == "gruvbox" then
	vim.o.background = "dark"

	require("gruvbox").setup({
		contrast = "medium",
		overrides = {
			-- Funktionen
			["@function"] = { fg = "#89b4fa", bold = true },
			["@function.call"] = { fg = "#89b4fa" },

			-- Typen und Strukturen
			["@type"] = { fg = "#f9e2af" },
			["@type.builtin"] = { fg = "#f9e2af" },
			["@constructor"] = { fg = "#94e2d5" },

			-- Variablen
			["@variable"] = { fg = "#cdd6f4" },
			["@variable.parameter"] = { fg = "#fab387" },

			-- Schlüsselwörter
			["@keyword"] = { fg = "#cba6f7", bold = true },
			["@keyword.return"] = { fg = "#f38ba8", bold = true },

			-- Strings und Zahlen
			["@string"] = { fg = "#a6e3a1" },
			["@number"] = { fg = "#fab387" },
			["@constant"] = { fg = "#f9e2af" },

			-- Makros und Kommentare
			["@constant.macro"] = { fg = "#f38ba8", bold = true },
			["@comment"] = { fg = "#928374", italic = true },
		},
	})

	vim.cmd.colorscheme("gruvbox")
elseif theme == "catppuccin-mocha" then
	vim.cmd.colorscheme("catppuccin-mocha")
end
