return {
  "rachartier/tiny-inline-diagnostic.nvim",
  event = "VeryLazy",
  priority = 1000,
  config = function()
    require("tiny-inline-diagnostic").setup({
      -- Available: "modern", "classic", "minimal", "powerline", "ghost", "simple", "nonerdfont", "amongus"
      preset = "simple",
      transparent_bg = true,
      options = {
        set_arrow_to_diag_color = false,
        add_messages = {
          display_count = true,
        },
        multilines = {
          enabled = true,
        },
      },
      signs = {
        diag = ""
      }
    })
  end,
}
