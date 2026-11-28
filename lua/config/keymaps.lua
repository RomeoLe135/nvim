-- General

vim.keymap.set("n", "<leader>w", "<cmd>write<cr>", {
	desc = "Save file",
	silent = true,
})

vim.keymap.set("n", "<leader>q", "<cmd>quit<cr>", {
	desc = "Quit window",
	silent = true,
})

vim.keymap.set("v", "<leader>y", '"+y', {
	desc = "Yank to system clipboard",
	silent = true,
})

vim.keymap.set("n", "<C-h>", "<C-w>h", {
	desc = "Focus left window",
})

vim.keymap.set("n", "<C-l>", "<C-w>l", {
	desc = "Focus right window",
})

vim.keymap.set("n", "<C-j>", "<C-w>j", {
	desc = "Focus lower window",
})

vim.keymap.set("n", "<C-k>", "<C-w>k", {
	desc = "Focus upper window",
})

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

vim.keymap.set({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete without yanking" })

vim.keymap.set("n", "<leader>|", function()
	vim.cmd("rightbelow vsplit")
	require("telescope.builtin").find_files()
end, {
	desc = "Open file in right split",
})

vim.keymap.set("n", "<leader>t", function()
	vim.cmd("belowright split | terminal")
end, {
	desc = "Open terminal below",
})

vim.keymap.set("n", "<leader>sr", function()
	local search = vim.fn.input("Search for: ")
	if search == "" then
		return
	end

	local replace = vim.fn.input("Replace with: ")

	local pattern = vim.fn.escape(search, [[/\]])
	local replacement = vim.fn.escape(replace, [[/\&]])

	vim.cmd("%s/\\V" .. pattern .. "/" .. replacement .. "/gc")
end, {
	desc = "Replace in file",
})

vim.keymap.set("v", "<leader>sr", function()
	local search = vim.fn.input("Search for: ")
	if search == "" then
		return
	end

	local replace = vim.fn.input("Replace with: ")

	local start_line = vim.fn.line("'<")
	local end_line = vim.fn.line("'>")

	local pattern = vim.fn.escape(search, [[/\]])
	local replacement = vim.fn.escape(replace, [[/\&]])

	vim.cmd(start_line .. "," .. end_line .. "s/\\V" .. pattern .. "/" .. replacement .. "/gc")
end, {
	desc = "Replace in selection",
})
-- Diagnostics

vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, {
	desc = "Show diagnostic message",
})

vim.keymap.set("n", "[e", function()
	vim.diagnostic.jump({ count = -1 })
end, {
	desc = "Previous diagnostic",
})

vim.keymap.set("n", "]e", function()
	vim.diagnostic.jump({ count = 1 })
end, {
	desc = "Next diagnostic",
})

vim.keymap.set("n", "<leader>xx", vim.diagnostic.setqflist, {
	desc = "All diagnostics",
})

vim.keymap.set("n", "<leader>xX", function()
	vim.diagnostic.setqflist({ bufnr = 0 })
end, {
	desc = "Buffer diagnostics",
})

vim.keymap.set("n", "<leader>xl", vim.diagnostic.setloclist, {
	desc = "Diagnostic location list",
})

-- Telescope

-- Find files: Git root, otherwise current working directory
vim.keymap.set("n", "<leader><leader>", function()
	local git_root = vim.fn.systemlist("git rev-parse --show-toplevel")[1]

	if vim.v.shell_error == 0 and git_root then
		require("telescope.builtin").find_files({
			cwd = git_root,
		})
	else
		require("telescope.builtin").find_files()
	end
end, {
	desc = "Find files from Git root or cwd",
})
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", {
	desc = "Find files",
})

vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", {
	desc = "Find text",
})

vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>", {
	desc = "Find buffers",
})

vim.keymap.set("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", {
	desc = "Recent files",
})
