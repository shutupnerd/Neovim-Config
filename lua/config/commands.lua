vim.api.nvim_create_user_command("Hello", function()
	print("Hello World!")
end, { desc = "Print Hello World" })

vim.api.nvim_create_user_command("Azul", function()
	local root = vim.fs.root(0, { "sourcemap.json", "sync" })
	if not root then
		vim.notify("Open a file inside your project first", vim.log.levels.ERROR)
		return
	end

	vim.cmd("botright 8new")
	vim.fn.jobstart("azul", { term = true, cwd = root })
	vim.cmd("wincmd p")
end, { desc = "Run azul in a split" })
