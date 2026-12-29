return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ["*"] = {
          keys = {
            { "K", false },
            {
              "gh",
              function()
                return vim.lsp.buf.hover()
              end,
              desc = "Hover",
            },
            -- snacks picker の LSP Symbols を namu に置き換え
            { "<leader>ss", "<cmd>Namu symbols<cr>", desc = "Namu symbols" },
            -- 定義・参照ジャンプを glance に置き換え
            { "gd", "<cmd>Glance definitions<cr>", desc = "Goto Definition (Glance)", has = "definition" },
            { "gr", "<cmd>Glance references<cr>", desc = "References (Glance)", nowait = true },
            { "gy", "<cmd>Glance type_definitions<cr>", desc = "Goto Type Definition (Glance)" },
            { "gI", "<cmd>Glance implementations<cr>", desc = "Goto Implementation (Glance)" },
          },
        },

        pyright = {
          enabled = false,
        },

        ty = {
          enabled = false,
        },

        pyrefly = {
          mason = false, -- Mason 管理・自動インストール対象から外す
          cmd = { ".venv/bin/pyrefly", "lsp" },
          settings = {
            python = {
              analysis = {
                diagnosticMode = "openFilesOnly",
                inlayHints = {
                  variableTypes = false,
                  functionReturnTypes = true,
                },
              },
            },
          },
        },
      },
    },
  },
}
