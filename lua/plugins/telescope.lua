return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    -- List all uncommitted/staged files changed by the AI agent
    { "<leader>gt", "<cmd>Telescope git_status<cr>", desc = "Git Status (AI Changes)" },
    -- Fuzzy-jump directly to remaining files in the quickfix list
    { "<leader>qf", "<cmd>Telescope quickfix<cr>", desc = "Fuzzy Search Quickfix" },
    -- Standard file and symbol lookup
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
    { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Find Symbols" },
    -- Pick any repo commit and send its modified/added files to Quickfix
    {
      "<leader>gc",
      function()
        require("telescope.builtin").git_commits({
          attach_mappings = function(prompt_bufnr)
            local actions = require("telescope.actions")
            local action_state = require("telescope.actions.state")

            actions.select_default:replace(function()
              local selection = action_state.get_selected_entry()
              actions.close(prompt_bufnr)
              if not selection then
                return
              end

              local files = vim.fn.systemlist({
                "git",
                "diff-tree",
                "--no-commit-id",
                "--name-only",
                "--diff-filter=ACMR",
                "--root",
                "-r",
                selection.value,
              })

              local qf_items = {}
              for _, file in ipairs(files) do
                if file ~= "" then
                  table.insert(qf_items, { filename = file, lnum = 1, col = 1 })
                end
              end

              vim.fn.setqflist(qf_items, "r")
              vim.cmd("copen")
            end)
            return true
          end,
        })
      end,
      desc = "Review Files in Past Commit",
    },
  },
}
