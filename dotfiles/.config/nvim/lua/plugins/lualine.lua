return {
  "nvim-lualine/lualine.nvim",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    local function get_theme()
      if DEFAULT_BAR_COLOR == "none" then
        return nil
      else
        return DEFAULT_BAR_COLOR
      end
    end

    local colors = {
      active_bg = 'NONE',
      active_fg = '#ffffff',
      inactive_bg = 'NONE',
      inactive_fg = '#9A9A9A',
      blue = '#61AFEF',
      red = '#E06C75',
      yellow = '#E5C07B',
      orange = '#E28743',
      black = '#080808',
      white = '#c6c6c6',
      grey = '#303030',
    }

    local bubbles_theme = {
      normal = {
        a = { fg = colors.active_fg, bg = colors.active_bg, gui = 'bold' },
        b = { fg = colors.inactive_fg },
        c = { fg = colors.inactive_fg },
        x = { fg = colors.inactive_fg },
        y = { fg = colors.inactive_fg },
        z = { fg = colors.active_fg, bg = colors.active_bg, gui = 'bold' },
      },

      insert = { a = { fg = colors.blue, bg = colors.none, gui = 'bold' } },
      visual = { a = { fg = '#C678DD', bg = colors.none, gui = 'bold' } },
      replace = { a = { fg = colors.red, bg = colors.none, gui = 'bold' } },
      command = { a = { fg = colors.orange, bg = colors.none, gui = 'bold' } },

      inactive = {
        a = { fg = colors.inactive_fg },
        b = { fg = colors.inactive_fg },
        c = { fg = colors.inactive_fg },
      },
    }

    require('lualine').setup {
      options = {
        theme = get_theme() or bubbles_theme,
        component_separators = { left = ' ', right = ' ' },
        section_separators = { left = ' ', right = ' ' },
      },
      sections = {
        lualine_a = {
          {
            'mode',
            cond = function() return vim.fn.mode(1):sub(1, 1) == 'n' end,
            fmt = function(str) return '[' .. str .. ']' end,
            right_padding = 2,
          },
          {
            'mode',
            cond = function() return vim.fn.mode(1):sub(1, 1) ~= 'n' end,
            fmt = function(str) return '[' .. str .. ']' end,
            right_padding = 2,
          },
        },
        lualine_b = {
          { "encoding", },
          { "fileformat", },
        },
        lualine_c = {
          'branch',
          'diff',
          {
            'diagnostics',
            source = { 'nvim' },
            sections = { 'error' },
            diagnostics_color = { error = { fg = colors.red } },
          },
          {
            'diagnostics',
            source = { 'nvim' },
            sections = { 'warn' },
            diagnostics_color = { warn = { fg = colors.orange } },
          },
          {
            '%w',
            cond = function()
              return vim.wo.previewwindow
            end,
          },
          {
            '%r',
            cond = function()
              return vim.bo.readonly
            end,
          },
          {
            '%q',
            cond = function()
              return vim.bo.buftype == 'quickfix'
            end,
          },
        },
        lualine_x = {
          'filetype', 'progress',
          '%=',
        },
        lualine_y = {
          { 'filename', file_status = false, path = 1 },
        },
        lualine_z = {
          {
            'location',
            cond = function() return vim.fn.mode(1):sub(1, 1) == 'n' end,
            fmt = function(str) return '[' .. str .. ']' end,
            left_padding = 2,
          },
          {
            'location',
            cond = function() return vim.fn.mode(1):sub(1, 1) ~= 'n' end,
            fmt = function(str) return '[' .. str .. ']' end,
            left_padding = 2,
          },
        },
      },
      inactive_sections = {
        lualine_a = { 'filename' },
        lualine_b = {},
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = { 'location' },
      },
      tabline = {},
      extensions = {},
    }

    vim.api.nvim_create_autocmd("CmdlineEnter", {
      callback = function()
        require('lualine').hide()
      end
    })

    vim.api.nvim_create_autocmd("CmdlineLeave", {
      callback = function()
        require('lualine').hide({ unhide = true })
      end
    })
  end,
}
