return {
  {
    "kristijanhusak/vim-dadbod-ui",
    config = function(_, opts)
      vim.api.nvim_clear_autocmds({ event = "BufWritePost", pattern = "*.sql" })
      vim.g.db_ui_save_location = vim.fn.getcwd() .. "/"
    end,
  },
  {
    "kristijanhusak/vim-dadbod-completion",
    dependencies = {
      "hrsh7th/nvim-cmp",
      "tpope/vim-dadbod",
      "kristijanhusak/vim-dadbod-ui",
    },
    config = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "sql", "mysql", "plsql" },
        callback = function()
          -- Defer to ensure cmp is loaded
          vim.schedule(function()
            local ok, cmp = pcall(require, "cmp")
            if not ok then
              return
            end
            cmp.setup.buffer({
              sources = {
                { name = "vim-dadbod-completion" },
                { name = "buffer" },
              },
            })
          end)
        end,
      })
    end,
  },
}
