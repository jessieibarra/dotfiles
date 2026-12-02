return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	-- config = function ()
	-- 	local configs = require("nvim-treesitter.configs")
	-- 	configs.setup({
	-- 		ensure_installed = { "bash", "markdown_inline", "markdown", "dockerfile", "yaml", "css", "c", "lua", "rust", "vim", "vimdoc", "javascript", "html", "java", "python", "go", "hcl", "terraform" },
	-- 		sync_install = false,
	-- 		highlight = { enable = true },
	-- 		indent = { enable = true },
	-- 	})
	-- end
}
