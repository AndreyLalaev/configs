return {
  {
    "olimorris/codecompanion.nvim",
    version = "20.7.0",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "github/copilot.vim",
    },

    opts = {
      interactions = {
        chat = {
          adapter = "copilot",
        },
        inline = {
          adapter = "copilot",
        },
      }
    },
  }
}
