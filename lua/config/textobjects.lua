local move = require("nvim-treesitter-textobjects.move")
local select = require("nvim-treesitter-textobjects.select")

-- Funktionsnavigation
vim.keymap.set("n", "]f", function()
	move.goto_next_start("@function.outer", "textobjects")
end, { desc = "Next function" })

vim.keymap.set("n", "[f", function()
	move.goto_previous_start("@function.outer", "textobjects")
end, { desc = "Previous function" })

vim.keymap.set("n", "<leader>mf", function()
	move.goto_next_start("@function.outer", "textobjects")
end, { desc = "Next function" })

vim.keymap.set("n", "<leader>mF", function()
	move.goto_previous_start("@function.outer", "textobjects")
end, { desc = "Previous function" })

-- Schleifen
vim.keymap.set("n", "<leader>ml", function()
	move.goto_next_start("@loop.outer", "textobjects")
end, { desc = "Next loop" })

vim.keymap.set("n", "<leader>mL", function()
	move.goto_previous_start("@loop.outer", "textobjects")
end, { desc = "Previous loop" })

-- Bedingungen
vim.keymap.set("n", "<leader>mc", function()
	move.goto_next_start("@conditional.outer", "textobjects")
end, { desc = "Next condition" })

vim.keymap.set("n", "<leader>mC", function()
	move.goto_previous_start("@conditional.outer", "textobjects")
end, { desc = "Previous condition" })

-- Codeblöcke
vim.keymap.set("n", "]b", function()
	move.goto_next_start("@block.outer", "textobjects")
end, { desc = "Next code block" })

vim.keymap.set("n", "[b", function()
	move.goto_previous_start("@block.outer", "textobjects")
end, { desc = "Previous code block" })
vim.keymap.set("n", "<leader>mb", function()
	move.goto_next_start("@block.outer", "textobjects")
end, { desc = "Next code block" })

vim.keymap.set("n", "<leader>mB", function()
	move.goto_previous_start("@block.outer", "textobjects")
end, { desc = "Previous code block" })

-- Textobjekte auswählen
vim.keymap.set({ "x", "o" }, "af", function()
	select.select_textobject("@function.outer", "textobjects")
end, { desc = "Around function" })

vim.keymap.set({ "x", "o" }, "if", function()
	select.select_textobject("@function.inner", "textobjects")
end, { desc = "Inside function" })
