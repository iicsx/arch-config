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
  surface = '#1e1f1e',
  container_low = '#242424',
  container = '#292929',
  outline_alt = '#696969',
  outline = '#686a68',
  on_surface = '#f2f3f2',
  error = '#fd4663',
  tertiary = '#cc6666',
  secondary = '#5cd6d6',
  primary = '#67e467',
  secondary_container = '#166a6a',
  tertiary_container = '#641b1b',
  error_container = '#8f0118',
}
M.base16 = {
  base00 = '#1e1f1e',
  base01 = '#292929',
  base02 = '#333333',
  base03 = '#686a68',
  base04 = '#afb6af',
  base05 = '#f2f3f2',
  base06 = '#f2f3f2',
  base07 = '#f2f3f2',
  base08 = '#fd4663',
  base09 = '#cc6666',
  base0A = '#5cd6d6',
  base0B = '#67e467',
  base0C = '#e99696',
  base0D = '#93ec93',
  base0E = '#96e9e9',
  base0F = '#bef4f4',
}

return M
