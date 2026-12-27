vim.o.number = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = false
vim.o.clipboard = "unnamedplus"
vim.o.title = true
vim.o.titlestring = "Neovim - %t"

vim.o.undofile = true -- undo still works after reopening
vim.o.ignorecase = true -- case-insensitive search...
vim.o.smartcase = true -- ...unless you type a capital
vim.o.signcolumn = "yes" -- stops text shifting when errors appear
vim.o.scrolloff = 8 -- keeps context around the cursor

vim.diagnostic.config({ virtual_text = true })

--#region Format on Save""
vim.api.nvim_create_autocmd("BufWritePost", {
	pattern = { "*.lua", "*.luau" },
	callback = function(args)
		local result = vim.system({ "stylua", args.file }):wait()
		if result.code ~= 0 then
			vim.notify(result.stderr, vim.log.levels.ERROR)
		end
		vim.cmd("checktime")
	end,
})
--#endregion
