-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Execute Programming Language
local function run_file(lang)
  vim.cmd("write")

  local file = vim.fn.expand("%")
  local file_no_ext = vim.fn.expand("%:t:r")

  local commands = {
    python = "python3 " .. file,
    c = "gcc " .. file .. " -o " .. file_no_ext .. " && ./" .. file_no_ext,
    cpp = "g++ " .. file .. " -o " .. file_no_ext .. " && ./" .. file_no_ext,
    java = "javac " .. file .. " && java " .. file_no_ext,
    js = "node " .. file,
    bash = "bash " .. file,
    asm = "as --64 -g -o "
      .. file_no_ext
      .. ".o "
      .. file
      .. " && ld -o "
      .. file_no_ext
      .. " "
      .. file_no_ext
      .. ".o && gdb -ex 'layout asm' -ex 'layout regs' -ex 'break _start' -ex 'run' ./"
      .. file_no_ext,
  }

  local cmd = commands[lang]
  if not cmd then
    vim.notify("No runner for " .. lang, vim.log.levels.ERROR)
    return
  end

  if lang == "asm" then
    vim.cmd("tabnew | terminal " .. cmd)
  else
    vim.cmd("split | terminal " .. cmd)
  end
end

vim.keymap.set("n", "<leader>r", function()
  local langs = {
    { label = "Python", value = "python" },
    { label = "C", value = "c" },
    { label = "C++", value = "cpp" },
    { label = "Java", value = "java" },
    { label = "JavaScript", value = "js" },
    { label = "Bash", value = "bash" },
    { label = "Assembly (GNU)", value = "asm" },
  }

  vim.ui.select(langs, {
    prompt = "Run file as:",
    format_item = function(item)
      return item.label
    end,
  }, function(choice)
    if choice then
      run_file(choice.value)
    end
  end)
end, { desc = "Run current file (select language)" })

-- Markview Preview
vim.api.nvim_set_keymap(
  "n",
  "<leader>m",
  "<CMD>Markview splitToggle<CR>",
  { desc = "Toggles `splitview` for current buffer." }
)

-- Execute Vusual selection
vim.keymap.set("v", "<leader>X", function()
  local start = vim.fn.getpos("'<")[2]
  local finish = vim.fn.getpos("'>")[2]
  local lines = vim.fn.getline(start, finish)
  local code = table.concat(lines, "\n")
  loadstring(code)()
end, { desc = "Execute selected Lua code" })

-- Switch between Normal and Insert mode in terminal
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Terminal: insert → normal" })

-- Make Ctrl+Backspace behave like window-left
vim.keymap.set("n", "<BS>", "<C-w>h", { desc = "Window left (fix Ctrl-h)" })

-- Scrolling
vim.keymap.set("n", "<Down>", "<C-d>", { desc = "Scroll screen down" })
vim.keymap.set("n", "<Up>", "<C-u>", { desc = "Scroll screen up" })
