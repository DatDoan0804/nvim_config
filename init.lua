-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("TerminalNumbers", { clear = true }),
  callback = function()
    vim.opt_local.number = true
    vim.opt_local.relativenumber = true
  end,
})

vim.opt.cursorline = true
vim.opt.cursorlineopt = "both" -- or "line"

-- NVIM FOR FIREFOX
if vim.g.started_by_firenvim == true then
  -- Press <Esc> in Normal mode to blur text field and switch control to Vimium
  vim.keymap.set("n", "<Esc>", function()
    vim.cmd("stopinsert")
    vim.fn["firenvim#focus_page"]()
  end, { buffer = true, desc = "Blur Firenvim and focus browser/Vimium" })
end
