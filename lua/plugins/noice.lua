return {
  {
    "folke/noice.nvim",
    opts = {
      lsp = {
        hover = { enabled = true },
      },
      presets = {
        lsp_doc_border = true,
      },
      views = {
        hover = {
          border = { style = "rounded", padding = { 0, 1 } },
          size = { max_width = 80, max_height = 20 },
        },
      },
    },
  },
}
