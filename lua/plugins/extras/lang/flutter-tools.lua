return {
  "nvim-flutter/flutter-tools.nvim",
  lazy = false,
  dependencies = {
    "nvim-lua/plenary.nvim",
    "stevearc/dressing.nvim", -- optional for vim.ui.select
  },
  config = true,
  opts = function(_, opts)
    opts.inlay_hints = opts.inlay_hints or {}
    opts.inlay_hints.enabled = false
  end,
}
