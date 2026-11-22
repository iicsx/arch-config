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
  surface = '{{colors.surface.default.hex}}',
  container_low = '{{colors.surface_container_low.default.hex}}',
  container = '{{colors.surface_container.default.hex}}',
  outline_alt = '{{colors.outline_variant.default.hex}}',
  outline = '{{colors.outline.default.hex}}',
  on_surface = '{{colors.on_surface.default.hex}}',
  error = '{{colors.error.default.hex}}',
  tertiary = '{{colors.tertiary.default.hex}}',
  secondary = '{{colors.secondary.default.hex}}',
  primary = '{{colors.primary.default.hex}}',
  secondary_container = '{{colors.secondary_container.default.hex}}',
  tertiary_container = '{{colors.tertiary_container.default.hex}}',
  error_container = '{{colors.error_container.default.hex}}',
}
M.base16 = {
  base00 = '{{colors.surface.default.hex}}',
  base01 = '{{colors.surface_container.default.hex}}',
  base02 = '{{colors.surface_container_high.default.hex}}',
  base03 = '{{colors.outline.default.hex}}',
  base04 = '{{colors.on_surface_variant.default.hex}}',
  base05 = '{{colors.on_surface.default.hex}}',
  base06 = '{{colors.on_surface.default.hex}}',
  base07 = '{{colors.on_background.default.hex}}',
  base08 = '{{colors.error.default.hex}}',
  base09 = '{{colors.tertiary.default.hex}}',
  base0A = '{{colors.secondary.default.hex}}',
  base0B = '{{colors.primary.default.hex}}',
  base0C = '{{colors.tertiary_fixed_dim.default.hex}}',
  base0D = '{{colors.primary_fixed_dim.default.hex}}',
  base0E = '{{colors.secondary_fixed_dim.default.hex}}',
  base0F = '{{colors.secondary_fixed.default.hex}}',
}

return M
