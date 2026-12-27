vim.pack.add({ "https://github.com/lopi-py/luau-lsp.nvim" })

require("luau-lsp").setup({
	platform = {
		type = "roblox",
	},
	sourcemap = {
		enabled = true,
		autogenerate = false,
		sourcemap_file = "sourcemap.json",
	},

	fflags = {
		enable_new_solver = true,
	},
})
