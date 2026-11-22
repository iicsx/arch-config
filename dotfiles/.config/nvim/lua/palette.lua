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
  surface = '#191826',
  container_low = '#1d1b2c',
  container = '#221f32',
  outline_alt = '#656377',
  outline = '#666473',
  on_surface = '#f2f2f3',
  error = '#fd4663',
  tertiary = '#cc66c0',
  secondary = '#a65cd6',
  primary = '#7667e4',
  secondary_container = '#49166a',
  tertiary_container = '#641b5c',
  error_container = '#8f0118',
}
M.base16 = {
  base00 = '#191826',
  base01 = '#221f32',
  base02 = '#2a273f',
  base03 = '#666473',
  base04 = '#b0afb6',
  base05 = '#f2f2f3',
  base06 = '#f2f2f3',
  base07 = '#f2f2f3',
  base08 = '#fd4663',
  base09 = '#cc66c0',
  base0A = '#a65cd6',
  base0B = '#7667e4',
  base0C = '#e996df',
  base0D = '#9d93ec',
  base0E = '#c896e9',
  base0F = '#debef4',
}

return M
