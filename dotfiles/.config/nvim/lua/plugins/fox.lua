return {
  "iicsx/nvim-fox",
  event = "ModeChanged", -- intended for "when entering visual mode" but oh well
  config = function()
    require("fox").setup({
      context = {
        enable = true,
        border = BORDER_STYLE
      },
    })

    vim.api.nvim_set_keymap('v', '<leader>cf', ":FoxOpen<CR>", { noremap = true, silent = true })
    vim.api.nvim_set_keymap('n', '<leader>cs', ":FoxSticky<CR>", { noremap = true, silent = true })
    vim.api.nvim_set_keymap('n', '<leader>cc', ":FoxClose<CR>", { noremap = true, silent = true })
  end,
}
