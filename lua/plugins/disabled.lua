local sql_ft = { "sql", "mysql", "plsql" }

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pylsp = {
          settings = {
            pylsp = {
              plugins = {
                pycodestyle = {
                  enabled = false,
                  ignore = { "E501", "W391" },
                },
              },
            },
          },
        },
        gopls = {
          settings = {
            gopls = {
              hints = {
                assignVariableTypes = false,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
              },
            },
          },
        },
      },
    },
  },
  -- Delete sqlfluff in mason
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.tbl_filter(function(pkg)
        return pkg ~= "sqlfluff"
      end, opts.ensure_installed or {})
    end,
  },

  -- Delete sqlfluff in nvim-lint
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = function(_, opts)
      for _, ft in ipairs(sql_ft) do
        if opts.linters_by_ft and opts.linters_by_ft[ft] then
          opts.linters_by_ft[ft] = vim.tbl_filter(function(linter)
            return linter ~= "sqlfluff"
          end, opts.linters_by_ft[ft])
        end
      end
    end,
  },

  -- Delete sqlfluff in conform.nvim
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = function(_, opts)
      opts.formatters = opts.formatters or {}
      opts.formatters.sqlfluff = nil

      for _, ft in ipairs(sql_ft) do
        if opts.formatters_by_ft and opts.formatters_by_ft[ft] then
          opts.formatters_by_ft[ft] = vim.tbl_filter(function(f)
            return f ~= "sqlfluff"
          end, opts.formatters_by_ft[ft])
        end
      end
    end,
  },
}
