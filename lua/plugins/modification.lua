return {
  {
    "snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          pick = function(cmd, opts)
            return LazyVim.pick(cmd, opts)()
          end,
          header = [[



     ██╗███████╗███████╗██╗   ██╗███████╗     ██████╗██╗  ██╗██████╗ ██╗███████╗████████╗
     ██║██╔════╝██╔════╝██║   ██║██╔════╝    ██╔════╝██║  ██║██╔══██╗██║██╔════╝╚══██╔══╝
     ██║█████╗  ███████╗██║   ██║███████╗    ██║     ███████║██████╔╝██║███████╗   ██║   
██   ██║██╔══╝  ╚════██║██║   ██║╚════██║    ██║     ██╔══██║██╔══██╗██║╚════██║   ██║   
╚█████╔╝███████╗███████║╚██████╔╝███████║    ╚██████╗██║  ██║██║  ██║██║███████║   ██║   
 ╚════╝ ╚══════╝╚══════╝ ╚═════╝ ╚══════╝     ╚═════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝╚══════╝   ╚═╝   
          ]],
          -- stylua: ignore
          ---@type snacks.dashboard.Item[]
          keys = {
            { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
            { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
            { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
            { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
            { icon = " ", key = "s", desc = "Restore Session", section = "session" },
            { icon = " ", key = "x", desc = "Lazy Extras", action = ":LazyExtras" },
            { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
            { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          },
        },
      },
    },
  },
  {
    "nvim-mini/mini.comment",
    event = "VeryLazy",
    opts = {
      hooks = {
        pre = function()
          local ft = vim.bo.filetype
          if ft == "sql" then
            vim.bo.commentstring = "-- %s"
          end
        end,
      },
    },
  },

  -- {
  --   "folke/edgy.nvim",
  --   optional = true,
  --   opts = function(_, opts)
  --     opts.right = opts.right or {}
  --     table.insert(opts.right, {
  --       title = "Database",
  --       ft = "dbui",
  --       pinned = true,
  --       width = 0.3,
  --       open = function()
  --         vim.cmd("DBUI")
  --       end,
  --     })
  --
  --     opts.bottom = opts.bottom or {}
  --     table.insert(opts.bottom, {
  --       title = "DB Query Result",
  --       ft = "dbout",
  --     })
  --   end,
  --   config = function(_, opts)
  --     local edgy = require("edgy")
  --     edgy.setup(opts)
  --
  --     -- Autocomando: cuando cambies de buffer SQL, enfoca su resultado
  --     vim.api.nvim_create_autocmd("BufEnter", {
  --       pattern = "*.sql",
  --       callback = function()
  --         local bufnr = vim.api.nvim_get_current_buf()
  --         -- busca el buffer de resultados asociado
  --         for _, win in ipairs(vim.api.nvim_list_wins()) do
  --           local buf = vim.api.nvim_win_get_buf(win)
  --           if vim.bo[buf].filetype == "dbout" then
  --             -- asumimos que cada resultado tiene b:db_parent_buffer
  --             if vim.b[buf].db_parent_buffer == bufnr then
  --               vim.api.nvim_set_current_win(win)
  --               return
  --             end
  --           end
  --         end
  --       end,
  --     })
  --   end,
  -- },
}
