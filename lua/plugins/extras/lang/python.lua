return {
  {
    "nvim-neotest/neotest",
    optional = true,
    dependencies = {
      "nvim-neotest/neotest-python",
    },
    opts = {
      adapters = {
        ["neotest-python"] = {
          python = LazyVim.get_pkg_path("debugpy", "/venv/bin/python"),
        },
      },
    },
  },
  {
    "nvim-neotest/neotest-python",
  },
  {
    "mfussenegger/nvim-dap-python",
    ft = "python",
    keys = {
      {
        "<leader>dPt",
        function()
          require("dap-python").test_method()
        end,
        desc = "Debug Method",
        ft = "python",
      },
      {
        "<leader>dPc",
        function()
          require("dap-python").test_class()
        end,
        desc = "Debug Class",
        ft = "python",
      },
      {
        "<leader>dPr",
        function()
          require("dap").repl.open()
        end,
        desc = "Debug Repl",
        ft = "python",
      },
      {
        "<leader>dPb",
        "<cmd>DapToggleBreakpoint<cr>",
        desc = "Debug Repl",
        ft = "python",
      },
    },
    config = function()
      require("dap-python").setup(LazyVim.get_pkg_path("debugpy", "/venv/bin/python"))
    end,
  },
}
