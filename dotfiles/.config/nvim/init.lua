local function module_exists(name)
  local ok, _ = pcall(require, name)

  return ok
end

BORDER_STYLE = "single"

require("set")
require("lsp")
require("remap")

WITH_CATS = module_exists("nixCats")

local theme_index = 1
local themes = {
  "noctalia",
  "poimandres",
  "NeoSolarized",
  "oh-lucy",
  "sonokai",
  "tokyonight",
  "tokyodark",
  "koda-moss"
}

DEFAULT_COLOR = themes[theme_index]
DEFAULT_BAR_COLOR = "none"

if not WITH_CATS then
  require("config.lazy")
end

require("config.colors")

function CC(index)
  if index == nil or index <= 0 or index > #themes then
    return vim.notify("Could not change theme, index out of range. Current theme: " .. themes[theme_index])
  end

  SC(themes[index])

  local theme = themes[index]

  vim.notify("Changed color scheme to " .. theme)
  theme_index = index
end

vim.cmd("TransparentEnable")

SC()

local palette_signal = vim.uv.new_signal()
_G.__palette_signal = palette_signal

local ok, err = palette_signal:start("sigusr1", vim.schedule_wrap(function()
  package.loaded.palette = nil
  vim.cmd.colorscheme("noctalia")
end))

if not ok then vim.notify("SIGUSR1 listener failed: " .. tostring(err)) end
