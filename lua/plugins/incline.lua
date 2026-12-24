return {
  {
    "b0o/incline.nvim",
    event = "VeryLazy",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      local devicons = require("nvim-web-devicons")
      local helpers = require("incline.helpers")

      require("incline").setup({
        window = {
          padding = 0,
          margin = { horizontal = 0, vertical = 1 },
          placement = {
            horizontal = "right",
            vertical = "top",
          },
        },
        hide = {
          cursorline = true,
        },
        render = function(props)
          -- ファイル名だけを取得（":t" は末尾のファイル名のみ）
          local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
          if filename == "" then
            filename = "[No Name]"
          end

          local ft_icon, ft_color = devicons.get_icon_color(filename)
          local modified = vim.bo[props.buf].modified

          return {
            ft_icon and { " ", ft_icon, " ", guibg = ft_color, guifg = helpers.contrast_color(ft_color) } or "",
            " ",
            { filename, gui = modified and "bold,italic" or "bold" },
            modified and { " ●", guifg = "#e0af68" } or "",
            " ",
            guibg = props.focused and "#3b4261" or "#292e42",
          }
        end,
      })
    end,
  },
}
