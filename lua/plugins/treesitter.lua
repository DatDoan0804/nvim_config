return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",

  config = function()
    require("nvim-treesitter").install({
      "lua",
      "vim",
      "vimdoc",
      "javascript",
      "typescript",
      "python",
      "html",
      "css",
      "json",
      "bash",
    })

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)

        if lang then
          pcall(vim.treesitter.start, args.buf, lang)
        end
      end,
    })
  end,
}
