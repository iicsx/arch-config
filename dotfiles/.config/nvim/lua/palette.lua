-- Noctalia-generated Neovim palette.
local M = {}
-- if _G.__palette_signal then
--   _G.__palette_signal:stop()
--   _G.__palette_signal:close()
-- end
--
-- local signal = vim.uv.new_signal()
-- _G.__palette_signal = signal
-- signal:start(
--   'sigusr1',
--   vim.schedule_wrap(function()
--     CC(1)
--   end)
-- )

M.palette = {
  surface = '#291514',
  container_low = '#301817',
  container = '#371c1b',
  outline_alt = '#756160',
  outline = '#726261',
  on_surface = '#f3f2f2',
  error = '#cb2d27',
  tertiary = '#33ccff',
  secondary = '#de9e54',
  primary = '#e46c67',
  secondary_container = '#6e4312',
  tertiary_container = '#006080',
  error_container = '#420d0a',
}
M.base16 = {
  base00 = '#291514',
  base01 = '#371c1b',
  base02 = '#452221',
  base03 = '#726261',
  base04 = '#b6afaf',
  base05 = '#f3f2f2',
  base06 = '#f3f2f2',
  base07 = '#f3f2f2',
  base08 = '#cb2d27',
  base09 = '#33ccff',
  base0A = '#de9e54',
  base0B = '#e46c67',
  base0C = '#80dfff',
  base0D = '#ec9693',
  base0E = '#eac294',
  base0F = '#f4dbbe',
}

return M
