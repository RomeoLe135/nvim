local dap = require("dap")

-- CodeLLDB Adapter
dap.adapters.codelldb = {
	type = "server",
	port = "${port}",
	executable = {
		command = "codelldb",
		args = { "--port", "${port}" },
	},
}

-- C Debug-Konfiguration
dap.configurations.c = {
	{
		name = "Launch C program",
		type = "codelldb",
		request = "launch",
		program = function()
			return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
		end,
		cwd = "${workspaceFolder}",
		stopOnEntry = false,
	},
}

-- DAP Keymaps
vim.keymap.set("n", "<F5>", dap.continue, {
	desc = "Debug: Start / Continue",
})

vim.keymap.set("n", "<F9>", dap.toggle_breakpoint, {
	desc = "Debug: Toggle Breakpoint",
})

vim.keymap.set("n", "<F10>", dap.step_over, {
	desc = "Debug: Step Over",
})

vim.keymap.set("n", "<F11>", dap.step_into, {
	desc = "Debug: Step Into",
})

vim.keymap.set("n", "<F12>", dap.step_out, {
	desc = "Debug: Step Out",
})

vim.keymap.set("n", "<leader>du", dap.step_back, {
	desc = "Debug: Step Back",
})

vim.keymap.set("n", "<leader>dr", dap.repl.open, {
	desc = "Debug: Open REPL",
})

vim.keymap.set("n", "<leader>dt", dap.terminate, {
	desc = "Debug: Terminate",
})
