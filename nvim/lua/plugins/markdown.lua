-- return {
--     "iamcco/markdown-preview.nvim",
--     cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
--     ft = { "markdown" },
--     -- You need to run ":Lazy build markdown-preview.nvim" to install the plugin
--     build = function()
--         vim.fn["mkdp#util#install"]()
--     end,
-- 	keys = {
-- 		{ "<leader>mp", "<cmd>MarkdownPreview<cr>", desc = "MarkdownPreview" },
-- 		{ "<leader>M", "<cmd>MarkdownPreviewToggle<cr>", desc = "MarkdownPreviewToggle" },
-- 	},
-- }

return {
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    build = "cd app && npm install",
    init = function()
      vim.g.mkdp_filetypes = { "markdown" }
    end,
    ft = { "markdown" },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" }, -- "codecompanion", "codecompanion_chat_input"
    config = function()
      require("render-markdown").setup({
        yaml = { enabled = false },
      })
    end,
  },
}
