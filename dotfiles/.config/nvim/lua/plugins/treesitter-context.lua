return {
  "nvim-treesitter/nvim-treesitter-context",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    require('treesitter-context').setup {
      enable = true,
    }

    vim.keymap.set("n", "[c", function()
      require("treesitter-context").go_to_context(vim.v.count1) -- jump to immediate context
    end, { silent = true })
  end,
}
