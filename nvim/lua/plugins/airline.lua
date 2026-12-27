return {
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
      theme = 'vscode',
      sections = {
        lualine_a = {'mode'},
        lualine_b = {'branch', 'diff', {'diagnostics', icons_enabled = false}},
        lualine_c = {{'filename', path = 1}},
        lualine_x = {
          function()
            return vim.fn['tagbar#currenttag']('%s', '', 'f')
          end,
          'encoding',
          { 'fileformat', icons_enabled = false },
          'filetype',
        },
        lualine_y = {},
        lualine_z = {"%l/%L:%v"}
      },

      tabline = {
          lualine_a = {''},
          lualine_b = {''},
          lualine_c = {
            {
              'buffers',
              show_filename_only = false,
              mode = 4, -- Shows buffer name + buffer number

              max_length = function()
                return vim.o.columns * 9 / 10
              end,

              buffers_color = {
                active = function(section)
                  if vim.bo.modified then
                    -- dark yellow like in vscode theme
                    return {fg = "#000000", bg = "#FFD602"}
                  end
                  return 'lualine_a_normal'
                end,

                inactive = function(section)
                  -- grey like in vscode theme
                  return {"#808080"}
                end,
              },
            }
          },
          lualine_x = {},
          lualine_y = {},
          lualine_z = {''}
      },
    }
  }
}
