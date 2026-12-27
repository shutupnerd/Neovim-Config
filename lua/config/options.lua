vim.o.number = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = false
vim.o.clipboard = "unnamedplus"
vim.o.title = true
vim.o.titlestring = "Neovim - %t"

vim.g.netrw_keepdir = 0
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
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

--#region Auto update path""
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		local path = vim.api.nvim_buf_get_name(0)
		if path ~= "" then
			vim.fn.chdir(vim.fn.fnamemodify(path, ":p:h"))
		end
	end,
})
--#endregion
