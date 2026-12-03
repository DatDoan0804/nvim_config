return {
  "glacambre/firenvim",
  build = ":call firenvim#install(0)",
  config = function()
    if vim.g.started_by_firenvim == true then
      vim.o.laststatus = 0
    end
  end,
}
