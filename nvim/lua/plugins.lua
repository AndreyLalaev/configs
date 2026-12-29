return {
  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
        python = { "ruff_format", "ruff_organize_imports" },
        rust = { "rustfmt" },
      },
      format_on_save = {
        -- These options will be passed to conform.format()
        timeout_ms = 500,
        lsp_format = "fallback",
      },
    },
  },
  {
    'Mofiqul/vscode.nvim',
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd([[colorscheme vscode]])
    end,
  },
  {
    -- dependency of fzf.vim (https://github.com/junegunn/fzf.vim#installation)
    "junegunn/fzf",
  },
  {
    'junegunn/fzf.vim',
    keys = {
      {"<C-f>", "<cmd>:FZF<cr>"},
      {"<C-g>", "<cmd>:RG<cr>"},
      -- search the word under the cursor
      {"<C-s>", function() vim.cmd("RG " .. vim.fn.expand("<cword>")) end},
    },
  },
  {
    "rust-lang/rust.vim",
    config = function()
      vim.g.rustfmt_autosave = 1
    end,
  },
  {
    "stevearc/oil.nvim",
    lazy = false,
    opts = {
      default_file_explorer = true,
      skip_confirm_for_simple_edits = true,
      view_options = {
        show_hidden = true,
      },
    },
  },
  {
    "jake-stewart/multicursor.nvim",
    branch = "1.0",
    config = function()
      local mc = require("multicursor-nvim")
      mc.setup()

      local set = vim.keymap.set

      -- Add or skip cursor above/below the main cursor.
      set({"n", "x"}, "<c-k>", function() mc.lineAddCursor(-1) end)
      set({"n", "x"}, "<c-j>", function() mc.lineAddCursor(1) end)
      set({"n", "x"}, "<leader><up>", function() mc.lineSkipCursor(-1) end)
      set({"n", "x"}, "<leader><down>", function() mc.lineSkipCursor(1) end)

      -- Add or skip adding a new cursor by matching word/selection
      set({"n", "x"}, "<leader>n", function() mc.matchAddCursor(1) end)
      set({"n", "x"}, "<leader>s", function() mc.matchSkipCursor(1) end)
      set({"n", "x"}, "<leader>N", function() mc.matchAddCursor(-1) end)
      set({"n", "x"}, "<leader>S", function() mc.matchSkipCursor(-1) end)

      -- Add and remove cursors with control + left click.
      set("n", "<c-leftmouse>", mc.handleMouse)
      set("n", "<c-leftdrag>", mc.handleMouseDrag)
      set("n", "<c-leftrelease>", mc.handleMouseRelease)

      -- Disable and enable cursors.
      set({"n", "x"}, "<c-q>", mc.toggleCursor)

      -- Mappings defined in a keymap layer only apply when there are
      -- multiple cursors. This lets you have overlapping mappings.
      mc.addKeymapLayer(function(layerSet)

          -- Select a different cursor as the main one.
          layerSet({"n", "x"}, "<left>", mc.prevCursor)
          layerSet({"n", "x"}, "<right>", mc.nextCursor)

          -- Delete the main cursor.
          layerSet({"n", "x"}, "<leader>x", mc.deleteCursor)

          -- Enable and clear cursors using escape.
          layerSet("n", "<esc>", function()
              if not mc.cursorsEnabled() then
                  mc.enableCursors()
              else
                  mc.clearCursors()
              end
          end)
      end)

      -- Customize how cursors look.
      local hl = vim.api.nvim_set_hl
      hl(0, "MultiCursorCursor", { reverse = true })
      hl(0, "MultiCursorVisual", { link = "Visual" })
      hl(0, "MultiCursorSign", { link = "SignColumn"})
      hl(0, "MultiCursorMatchPreview", { link = "Search" })
      hl(0, "MultiCursorDisabledCursor", { reverse = true })
      hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
      hl(0, "MultiCursorDisabledSign", { link = "SignColumn"})
    end
  },
  {
    "preservim/tagbar",
    lazy = false,
  },
  {
    'nvim-mini/mini.pairs',
    version = false,
    config = function()
      require('mini.pairs').setup()
    end
  },
}
