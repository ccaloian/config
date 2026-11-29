return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	enabled = true,
	config = function()
		local ts = require("nvim-treesitter")

		-- Installs any missing parsers from this list and skips ones already installed.
		ts.install({
			"bash",
			"c",
			"cmake",
			"cpp",
			"cuda",
			"dockerfile",
			"go",
			"gomod",
			"gotmpl",
			"gowork",
			"java",
			"javascript",
			"json",
			"lua",
			"markdown",
			"python",
			"rust",
			"scala",
			"sql",
			"toml",
			"typescript",
			"vim",
			"yaml",
		})

		vim.api.nvim_create_autocmd("FileType", {
			callback = function(ev)
				-- Enable Neovim's built-in Treesitter highlighting if a parser exists.
				if pcall(vim.treesitter.start, ev.buf) then
					-- Enable Treesitter indentation when an indents query is available.
					local lang = vim.treesitter.language.get_lang(ev.match)
					if lang and vim.treesitter.query.get(lang, "indents") then
						vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end
			end,
		})
	end,
}
