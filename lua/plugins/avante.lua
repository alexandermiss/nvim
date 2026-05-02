return {
  "yetone/avante.nvim",
  event = "VeryLazy",
  version = false, -- Never set this value to "*"! Never!
  enabled = true,
  opts = {
    provider = "deepseek",
    providers = {
      -- copilot = function()
      --   return {}
      -- end,
      claude = {
        -- provider = "claude",
        endpoint = "https://api.anthropic.com",
        model = "claude-sonnet-4-20250514",
        api_key = os.getenv("ANTHROPIC_API_KEY"),
      },
      openrouter = {
        -- provider = "openrouter",
        endpoint = "https://openrouter.ai/api/v1",
        __inherited_from = "openai",
        model = "deepseek/deepseek-r1",
        api_key = os.getenv("OPENROUTER_API_KEY"),
        extra = nil,
      },
      deepseek = {
        __inherited_from = "openai",
        api_key_name = "DEEPSEEK_API_KEY",
        endpoint = "https://api.deepseek.com",
        model = "deepseek-coder",
      },
    },
    -- disable_tools = true,
    behaviour = {
      auto_set_keymaps = true,
      enable_token_counting = true,
    },
    hints = { enabled = true },
    windows = {
      input = {
        height = 8,
      },
    },
    system_prompt = function()
      local hub = require("mcphub").get_hub_instance()
      return hub and hub:get_active_servers_prompt() or ""
    end,
    -- Using function prevents requiring mcphub before it's loaded
    custom_tools = function()
      return {
        require("mcphub.extensions.avante").mcp_tool(),
      }
    end,

    -- mcp = {
    --   command = { "uv", "run", "/home/me/Documents/mys/my_mcp/mcp.py" },
    --   env = {
    --     PYTHONUNBUFFERED = "1",
    --   },
    -- },
  },
  build = "make",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    --- The below dependencies are optional,
    "nvim-mini/mini.pick", -- for file_selector provider mini.pick
    "nvim-telescope/telescope.nvim", -- for file_selector provider telescope
    "hrsh7th/nvim-cmp", -- autocompletion for avante commands and mentions
    "ibhagwan/fzf-lua", -- for file_selector provider fzf
    "stevearc/dressing.nvim", -- for input provider dressing
    "folke/snacks.nvim", -- for input provider snacks
    "nvim-tree/nvim-web-devicons", -- or echasnovski/mini.icons
    -- "zbirenbaum/copilot.lua", -- for providers='copilot'
    {
      -- support for image pasting
      "HakonHarnes/img-clip.nvim",
      event = "VeryLazy",
      opts = {
        -- recommended settings
        default = {
          embed_image_as_base64 = false,
          prompt_for_file_name = false,
          drag_and_drop = {
            insert_mode = true,
          },
          -- required for Windows users
          use_absolute_path = true,
        },
      },
    },
    {
      -- Make sure to set this up properly if you have lazy=true
      "MeanderingProgrammer/render-markdown.nvim",
      opts = {
        file_types = { "markdown", "Avante" },
      },
      ft = { "markdown", "Avante" },
    },
  },
}
