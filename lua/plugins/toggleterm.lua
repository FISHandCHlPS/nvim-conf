return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    opts = {
      -- Ctrl + @ で開閉
      open_mapping = [[<C-@>]],
      direction = "horizontal",
      size = 15,
      persist_mode = true,
      start_in_insert = true,
      insert_mappings = true,
      terminal_mappings = true,
      shade_terminals = false,
    },
    config = function(_, opts)
      require("toggleterm").setup(opts)

      local function set_terminal_keymaps()
        local map_opts = { buffer = 0, silent = true }
        -- ターミナルモードからノーマルモードへ抜ける
        vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], map_opts)
        vim.keymap.set("t", "jk", [[<C-\><C-n>]], map_opts)
        -- ターミナルを開いたまま上のウィンドウへフォーカス移動
        vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], map_opts)
      end

      vim.api.nvim_create_autocmd("TermOpen", {
        pattern = "term://*toggleterm#*",
        callback = set_terminal_keymaps,
      })
    end,
  },
}
