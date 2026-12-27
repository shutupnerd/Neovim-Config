vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/folke/lazydev.nvim",
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
})

require("lazydev").setup()

local blink = require("blink.cmp")

blink.setup({
	keymap = { preset = "super-tab" },
	completion = {
		trigger = { show_on_trigger_character = true },
		menu = {
			border = "rounded",
			draw = {
				columns = {
					{ "kind_icon" },
					{ "label", "label_description", gap = 1 },
					{ "kind" },
				},
			},
		},
		documentation = {
			auto_show = true,
			window = { border = "rounded" },
		},
	},
	signature = { enabled = true, window = { border = "rounded" } },
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		vim.keymap.set("i", ".", function()
			vim.schedule(function()
				blink.show()
			end)
			return "."
		end, { expr = true, buffer = args.buf })
	end,
})

vim.lsp.enable("lua_ls")
