return {
  "iicsx/gint-nvim",
  dependencies = {
    "tpope/vim-fugitive",
  },
  config = function()
    require("gint").setup({
      status = {
        enable = true,
        border = BORDER_STYLE
      },
      commit = {
        enable = true,
        border = BORDER_STYLE
      },
    })

    vim.keymap.set("n", "<leader>gs", ":GintStatus<CR>", {})
    vim.keymap.set("n", "<leader>gc", ":GintCommit<CR>", {})
  end,
}
