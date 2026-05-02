-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = LazyVim.safe_keymap_set

map("n", "<leader>Re", function()
  require("kulala").set_selected_env()
end, { desc = "Set selected env with kulala" })

map("n", "<leader>gPb", "<cmd>DapToggleBreakpoint<cr>", { desc = "Toggle Breakpoint" })
map("n", "<leader>gPr", function()
  require("dap").repl.open()
end, { desc = "Open DAP REPL" })

vim.opt.spell = false

-- vim.api.nvim_create_user_command("FlutterRun", function()
--   vim.cmd("FlutterRunEnv")
-- end, {})
