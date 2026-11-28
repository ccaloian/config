return {
	"olimorris/codecompanion.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-treesitter/nvim-treesitter",
	},
	opts = {
		adapters = {
			acp = {
				codex = function()
					return require("codecompanion.adapters").extend("codex", {
						defaults = {
							auth_method = "chat-gpt",
						},
					})
				end,
			},
		},
		interactions = {
			chat = {
				adapter = "codex",
			},
		},
		display = {
			chat = {
				window = {
					layout = "vertical",
					width = 0.45,
				},
				input = {
					layout = "split",
					height = 8,
				},
			},
		},
	},
	keys = {
		{
			"<leader>ac",
			"<cmd>CodeCompanionChat Toggle<cr>",
			mode = { "n", "v" },
			desc = "AI Chat",
		},
		{
			"<leader>aa",
			"<cmd>CodeCompanionActions<cr>",
			mode = { "n", "v" },
			desc = "AI Actions",
		},
		{
			"<leader>as",
			"<cmd>CodeCompanionChat Add<cr>",
			mode = "v",
			desc = "Send selection to AI",
		},
	},
}
