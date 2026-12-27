vim.keymap.set("n", "<C-Space>", "<Cmd>Ex<CR>", { desc = "Open file explorer" })

--Control + Alt + Space to open the folder in Windows explorer
vim.keymap.set("n", "<C-A-Space>", function()
	vim.ui.open(vim.fn.expand("%:p:h"))
end, { desc = "Open folder in Windows Explorer" })

vim.keymap.set({ "n" }, "<C-s>", "<Cmd>w<CR>", { desc = "Save file" })

vim.keymap.set({ "n", "v" }, "<C-c>", "y", { desc = "Copy selected" })

--#region Plugin keymaps
vim.keymap.set("n", "<leader>gg", function()
	vim.cmd("tabnew")
	vim.fn.jobstart("lazygit", {
		term = true,
		on_exit = function()
			vim.cmd("bdelete!")
		end,
	})
	vim.cmd("startinsert")
end, { desc = "Open lazygit" })
--#endregion

vim.keymap.set("n", "<leader>cd", "<cmd>cd %:p:h<CR>", { desc = "Set cd to current file." })
vim.keymap.set("n", "<leader>ve", "<Cmd>edit $MYVIMRC<CR>", { desc = "Edit init.lua" })
