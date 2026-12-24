return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.sections.lualine_c = {
        LazyVim.lualine.root_dir(),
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
        -- パスを省略せず全部表示する設定
        {
          "filename",
          -- path = 1: カレントディレクトリからの相対パス全体
          -- path = 2: 絶対パス全体（/から始まる）
          -- path = 3: 絶対パス全体（ホームディレクトリを ~ に短縮）
          path = 1,
          shorting_target = 0, -- 画面が狭くても極力省略しない
          symbols = {
            modified = " ●",
            readonly = " 󰌾",
            unnamed = "[No Name]",
          },
        },
      }
      return opts
    end,
  },
}
