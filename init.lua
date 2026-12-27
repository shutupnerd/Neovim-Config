vim.g.mapleader = " "

--loads all .lua files in /config
local config = vim.fn.stdpath("config")

for _, folder in ipairs({ "config", "plugins" }) do
	for name, kind in vim.fs.dir(config .. "/lua/" .. folder) do
		if kind == "file" and name:sub(-4) == ".lua" then
			require(folder .. "." .. name:sub(1, -5))
		end
	end
end
