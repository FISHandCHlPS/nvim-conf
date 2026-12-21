return {
  "keaising/im-select.nvim",
  event = "VeryLazy",
  config = function()
    require("im_select").setup({
      -- ノーマルモードに戻ったときのIME ID（英数・直接入力）
      -- 事前テストで Meltype の英数状態が返した数値に合わせてください
      default_im_select = "1033",

      -- im-select.exe の WSL から見たフルパス（<ユーザー名> を書き換え）
      default_command = "/mnt/c/Users/sakan/im-select.exe",

      -- デフォルト（英数）へ戻すイベント
      set_default_events = { "VimEnter", "FocusGained", "InsertLeave", "CmdlineLeave" },

      -- インサートモードに入ったときに直前のIME状態へ戻すイベント
      -- 移動の誤判定を防ぐため、まずは無効（空テーブル）にするか、必要に応じて有効化
      set_previous_events = { "InsertEnter" },

      -- WSL からの exe 呼び出しを非同期にして Neovim の引っかかりを防ぐ
      async_switch_im = false,
    })
  end,
}
