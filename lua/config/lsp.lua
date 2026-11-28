local capabilities = require("cmp_nvim_lsp").default_capabilities()
-- LSP keymaps
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(event)
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
			buffer = event.buf,
			desc = "Go to definition",
		})

		vim.keymap.set("n", "K", vim.lsp.buf.hover, {
			buffer = event.buf,
			desc = "Show documentation",
		})

		vim.keymap.set("n", "gi", vim.lsp.buf.implementation, {
			buffer = event.buf,
			desc = "Go to implementation",
		})

		vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, {
			buffer = event.buf,
			desc = "Rename symbol",
		})

		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {
			buffer = event.buf,
			desc = "Code actions",
		})

		vim.keymap.set("n", "gr", vim.lsp.buf.references, {
			buffer = event.buf,
			desc = "Show references",
		})
	end,
})

-- LSP capabilities für nvim-cmp
vim.lsp.config("*", {
	capabilities = capabilities,
})

-- Enable language servers
vim.lsp.enable({
	"lua_ls",
	"pyright",
	"clangd",
	"jsonls",
})

-- LuaLS für Neovim konfigurieren
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				checkThirdParty = false,
			},
			telemetry = {
				enable = false,
			},
		},
	},
})
