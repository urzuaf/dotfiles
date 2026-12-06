return {
  {
    "zk-org/zk-nvim",
    lazy = false,
    opts = {
      picker = "snacks_picker",
      lsp = {
        config = {
          cmd = { "zk", "lsp" },
          name = "zk",
        },
        auto_attach = {
          enabled = true,
          filetypes = { "markdown" },
        },
      },
    },
    config = function(_, opts)
      require("zk").setup(opts)
    end,
    keys = {
      {
        "<leader>zd",
        function()
          local path = vim.fn.system({ vim.fn.expand("~/.local/bin/zk-daily"), "--print-path" })
          path = vim.trim(path)
          if vim.v.shell_error == 0 and path ~= "" then
            vim.cmd.edit(vim.fn.fnameescape(path))
          else
            vim.notify("Failed to open daily note: " .. path, vim.log.levels.ERROR)
          end
        end,
        desc = "Daily Note (Today)",
      },
      {
        "<leader>zy",
        function()
          require("zk.commands").get("ZkNotes")({ hrefs = { "daily" }, sort = { "created-" } })
        end,
        desc = "Recent Daily Notes",
      },
      {
        "<leader>zw",
        function()
          require("zk.commands").get("ZkNotes")({
            hrefs = { "daily" },
            createdAfter = "7 days ago",
            sort = { "created+" },
          })
        end,
        desc = "Weekly Daily Notes (Last 7d)",
      },
      {
        "<leader>zn",
        function()
          vim.ui.input({ prompt = "Note title: " }, function(title)
            if title and title ~= "" then
              require("zk.commands").get("ZkNew")({ dir = "notes", title = title })
            end
          end)
        end,
        desc = "New Note",
      },
      {
        "<leader>zs",
        function()
          vim.ui.input({ prompt = "Snippet title: " }, function(title)
            if title and title ~= "" then
              require("zk.commands").get("ZkNew")({ dir = "snippets", title = title })
            end
          end)
        end,
        desc = "New Snippet",
      },
      {
        "<leader>zf",
        "<cmd>ZkNotes { sort = { 'modified' } }<cr>",
        desc = "Find Notes",
      },
      {
        "<leader>zt",
        "<cmd>ZkTags<cr>",
        desc = "Find Notes by Tag",
      },
      {
        "<leader>zb",
        "<cmd>ZkBacklinks<cr>",
        desc = "Note Backlinks",
      },
      {
        "<leader>zl",
        "<cmd>ZkLinks<cr>",
        desc = "Note Outgoing Links",
      },
      {
        "<leader>ze",
        ":'<,'>ZkNewFromContentSelection { dir = 'notes', title = vim.fn.input('Extracted note title: ') }<cr>",
        mode = "v",
        desc = "Extract Selection to New Note",
      },
    },
  },
  -- Add which-key group label for zk notes
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>z", group = "notes (zk)", mode = { "n", "v" } },
      },
    },
  },
}
