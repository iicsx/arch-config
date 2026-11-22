-- Noctalia colorscheme. Uses the palette generated at lua/palette.lua when
-- available, and a bundled dark palette otherwise.
local fallback = {
  surface = "#191826",
  container_low = "#1d1b2c",
  container = "#221f32",
  outline_alt = "#656377",
  outline = "#666473",
  on_surface = "#f2f2f3",
  error = "#fd4663",
  tertiary = "#cc66c0",
  secondary = "#a65cd6",
  primary = "#7667e4",
  secondary_container = "#49166a",
  tertiary_container = "#641b5c",
  error_container = "#8f0118",
}

local ok, generated = pcall(require, "palette")
local p = ok and type(generated.palette) == "table" and generated.palette or {}
local c = setmetatable({}, { __index = function(_, key) return p[key] or fallback[key] end })

vim.o.termguicolors = true
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then vim.cmd("syntax reset") end
vim.g.colors_name = "noctalia"

local groups = {
  Normal = { fg = c.on_surface, bg = c.surface },
  NormalNC = { fg = c.on_surface, bg = c.surface },
  NormalFloat = { fg = c.on_surface, bg = c.container },
  ColorColumn = { bg = c.container_low },
  CursorLine = { bg = c.container_low },
  CursorLineNr = { fg = c.primary, bold = true },
  LineNr = { fg = c.outline },
  SignColumn = { fg = c.outline, bg = c.surface },
  Visual = { bg = c.secondary_container },
  Search = { fg = c.surface, bg = c.tertiary },
  IncSearch = { fg = c.surface, bg = c.primary, bold = true },
  MatchParen = { fg = c.primary, bold = true, underline = true },
  Pmenu = { fg = c.on_surface, bg = c.container },
  PmenuSel = { fg = c.on_surface, bg = c.secondary_container },
  FloatBorder = { fg = c.outline, bg = c.container },
  WinSeparator = { fg = c.outline_alt },
  StatusLine = { fg = c.on_surface, bg = c.container },
  StatusLineNC = { fg = c.outline, bg = c.surface },
  TabLine = { fg = c.outline, bg = c.container },
  TabLineSel = { fg = c.on_surface, bg = c.surface, bold = true },
  TabLineFill = { bg = c.surface },
  Comment = { fg = c.outline, italic = true },
  Constant = { fg = c.tertiary },
  String = { fg = c.primary },
  Character = { fg = c.primary },
  Number = { fg = c.tertiary },
  Boolean = { fg = c.tertiary, bold = true },
  Identifier = { fg = c.on_surface },
  Function = { fg = c.secondary },
  Statement = { fg = c.tertiary, bold = true },
  Conditional = { fg = c.tertiary, bold = true },
  Repeat = { fg = c.tertiary, bold = true },
  Operator = { fg = c.outline_alt },
  Type = { fg = c.primary },
  Special = { fg = c.secondary },
  PreProc = { fg = c.secondary },
  Error = { fg = c.error, bold = true },
  DiagnosticError = { fg = c.error },
  DiagnosticWarn = { fg = c.tertiary },
  DiagnosticInfo = { fg = c.primary },
  DiagnosticHint = { fg = c.secondary },
  DiagnosticUnderlineError = { undercurl = true, sp = c.error },
  DiagnosticUnderlineWarn = { undercurl = true, sp = c.tertiary },
  GitSignsAdd = { fg = c.primary },
  GitSignsChange = { fg = c.tertiary },
  GitSignsDelete = { fg = c.error },
  DiffAdd = { fg = c.primary, bg = c.container_low },
  DiffChange = { fg = c.tertiary, bg = c.container_low },
  DiffDelete = { fg = c.error, bg = c.container_low },
  DiffText = { fg = c.on_surface, bg = c.secondary_container },
  Title = { fg = c.primary, bold = true },
  Todo = { fg = c.tertiary, bold = true },
}

for group, style in pairs(groups) do
  vim.api.nvim_set_hl(0, group, style)
end

-- Tree-sitter captures and common plugin groups inherit the core syntax palette.
for group, target in pairs({
  ["@variable"] = "Identifier", ["@function"] = "Function",
  ["@function.call"] = "Function", ["@keyword"] = "Statement",
  ["@string"] = "String", ["@number"] = "Number",
  ["@type"] = "Type", ["@comment"] = "Comment",
  ["@constant"] = "Constant", ["@operator"] = "Operator",
  ["@property"] = "Identifier", ["@punctuation"] = "Operator",
  ["@tag"] = "Statement", ["@tag.attribute"] = "Type",
}) do
  vim.api.nvim_set_hl(0, group, { link = target })
end
