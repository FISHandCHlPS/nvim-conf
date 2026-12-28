return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      -- 1. モード表示を完全に消す
      opts.sections.lualine_a = {}

      -- 2. Gitブランチ（幅を取りすぎないよう長すぎるブランチ名は省略してもOK）
      opts.sections.lualine_b = {
        { "branch", icon = "" },
      }

      -- 3. メイン：エラー数・アイコン・フルパス（最優先でスペースを使う）
      opts.sections.lualine_c = {
        -- ※フルパス表示と被るため root_dir は外して幅を確保しています
        {
          "diagnostics",
          symbols = {
            error = LazyVim.config.icons.diagnostics.Error,
            warn = LazyVim.config.icons.diagnostics.Warn,
            info = LazyVim.config.icons.diagnostics.Info,
            hint = LazyVim.config.icons.diagnostics.Hint,
          },
        },
        { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
        {
          "filename",
          path = 1, -- 相対パス全体
          shorting_target = 0, -- 省略しない
          symbols = {
            modified = " ●",
            readonly = " 󰌾",
            unnamed = "[No Name]",
          },
        },
      }

      -- 4. 右側（必要なときだけ出る情報 + 控えめな実用情報）
      opts.sections.lualine_x = {
        -- 検索ヒット数（検索中だけ表示）
        { "searchcount", timeout = 500 },
        -- noice（入力中のコマンド・マクロ録画中だけ表示）
        {
          function()
            return require("noice").api.status.command.get()
          end,
          cond = function()
            return package.loaded["noice"] and require("noice").api.status.command.has()
          end,
          color = function()
            return { fg = Snacks.util.color("Statement") }
          end,
        },
        {
          function()
            return require("noice").api.status.mode.get()
          end,
          cond = function()
            return package.loaded["noice"] and require("noice").api.status.mode.has()
          end,
          color = function()
            return { fg = Snacks.util.color("Constant") }
          end,
        },
        -- dap（デバッグ中だけ表示）
        {
          function()
            return "  " .. require("dap").status()
          end,
          cond = function()
            return package.loaded["dap"] and require("dap").status() ~= ""
          end,
          color = function()
            return { fg = Snacks.util.color("Debug") }
          end,
        },
        -- プラグイン更新があるときだけ表示
        {
          require("lazy.status").updates,
          cond = require("lazy.status").has_updates,
          color = function()
            return { fg = Snacks.util.color("Special") }
          end,
        },
        -- UTF-8 / LF 以外のときだけ表示する文字コード・改行コード
        {
          "encoding",
          cond = function()
            local enc = vim.opt.fileencoding:get()
            return enc ~= "" and enc ~= "utf-8"
          end,
        },
        {
          "fileformat",
          cond = function()
            return vim.bo.fileformat ~= "unix"
          end,
        },
        -- 稼働中のLSP名（コンパクト表示）
        {
          function()
            local clients = vim.lsp.get_clients({ bufnr = 0 })
            if #clients == 0 then
              return ""
            end
            local names = {}
            for _, c in ipairs(clients) do
              table.insert(names, c.name)
            end
            return " " .. table.concat(names, ",")
          end,
          color = { fg = "#7aa2f7" },
        },
        -- Git差分
        {
          "diff",
          symbols = {
            added = LazyVim.config.icons.git.added,
            modified = LazyVim.config.icons.git.modified,
            removed = LazyVim.config.icons.git.removed,
          },
          source = function()
            local gitsigns = vim.b.gitsigns_status_dict
            if gitsigns then
              return {
                added = gitsigns.added,
                modified = gitsigns.changed,
                removed = gitsigns.removed,
              }
            end
          end,
        },
      }

      -- 5. progressは削って、行:列だけシンプルに表示
      opts.sections.lualine_y = {
        { "location", padding = { left = 0, right = 1 } },
      }

      -- 6. 時刻は完全に消す
      opts.sections.lualine_z = {}

      return opts
    end,
  },
}
