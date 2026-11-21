return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  config = function()
    require('nvim-treesitter.install').compilers = { "gcc" }
  end,
}
