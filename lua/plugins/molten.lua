return {
  {
    "benlubas/molten-nvim",
    version = "^1.0.0",
    build = ":UpdateRemotePlugins",
    init = function()
      vim.g.molten_auto_open_output = true
      vim.g.molten_output_win_max_height = 12
    end,
    config = function()
      vim.keymap.set("n", "<leader>mi", ":MoltenInit nvim-jupyter<CR>", {
        desc = "Initialize Jupyter kernel",
      })

      vim.keymap.set("v", "<leader>mr", ":<C-u>MoltenEvaluateVisual<CR>", {
        desc = "Run selected code",
      })

      vim.keymap.set("n", "<leader>mo", ":noautocmd MoltenEnterOutput<CR>", {
        desc = "Show output",
      })

      vim.keymap.set("n", "<leader>mh", ":MoltenHideOutput<CR>", {
        desc = "Hide output",
      })

      vim.keymap.set("n", "<leader>md", ":MoltenDelete<CR>", {
        desc = "Delete output",
      })
    end,
  },

  {
    "GCBallesteros/jupytext.nvim",
    opts = {
      style = "markdown",
      output_extension = "md",
      force_ft = "markdown",
    },
  },
}
