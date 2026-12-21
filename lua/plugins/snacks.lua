return {
  "folke/snacks.nvim",

  keys = {
    { "<leader>gd", false },
    { "<leader>gD", false },
  },

  opts = {
    picker = {
      -- Snacks.words（カーソル下の単語ハイライト）
      words = {
        enabled = true,
        debounce = 200,
        modes = { "n", "i", "c" },
      },

      sources = {
        lsp_workspace_symbols = {
          transform = function(item)
            local path = (item.file or ""):gsub("\\", "/")

            if path:match("^%.venv/") or path:match("/%.venv/") then
              return false
            end

            return item
          end,
        },
      },

      layouts = {
        default = {
          layout = {
            box = "horizontal",
            width = 0.95,
            height = 0.9,
            {
              box = "vertical",
              width = 0.3,
              border = "rounded",
              title = "{title} {live} {flags}",
              title_pos = "center",
              { win = "input", height = 1, border = "bottom" },
              { win = "list", border = "none" },
            },
            {
              win = "preview",
              border = "rounded",
            },
          },
        },
      },
    },
  },
}
