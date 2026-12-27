return {
  {
    "NeogitOrg/neogit",
    lazy = true,
    dependencies = {
      "sindrets/diffview.nvim",
      -- For a custom log pager
      "m00qek/baleia.nvim",
      "ibhagwan/fzf-lua",
    },
    cmd = "Neogit",
    keys = {
      { "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" }
    },
    opts = {
      commit_editor = {
        spell_check = false,
        staged_diff_split_kind = "vsplit",
      },
    },
  },

  {
    "tpope/vim-fugitive",
  },

  {
    "airblade/vim-gitgutter",
  }
}
