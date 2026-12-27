vim.pack.add({ "https://github.com/windwp/nvim-autopairs" })

local autopairs = require("nvim-autopairs")
autopairs.setup()

-- "end" for Lua
autopairs.add_rules(require("nvim-autopairs.rules.endwise-lua"))

-- same idea for Luau
local endwise = require("nvim-autopairs.ts-rule").endwise
autopairs.add_rules({
	endwise("then$", "end", "luau"),
	endwise("do$", "end", "luau"),
	endwise("function.*%(.*%)$", "end", "luau"),
})
