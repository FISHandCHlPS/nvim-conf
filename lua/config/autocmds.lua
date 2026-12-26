-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.opt.updatetime = 1000

-- バッファ自動解放
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function(args)
    vim.bo[args.buf].bufhidden = "unload"
  end,
})

-- マークダウンの spell チェックを無効化
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    if vim.bo.buftype == "nofile" then
      vim.opt_local.spell = false
    end
  end,
})

-- 変数名に元の色を保ったまま下線だけ足す
local function set_lsp_ref_underline()
  for _, group in ipairs({ "LspReferenceText", "LspReferenceRead", "LspReferenceWrite" }) do
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    hl.underline = true
    if group == "LspReferenceWrite" then
      hl.bold = true
    end
    vim.api.nvim_set_hl(0, group, hl)
  end
end
set_lsp_ref_underline()
-- 今後テーマを切り替えたときにも再適用
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = set_lsp_ref_underline,
})

-- ブラウザは開かない
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    local ok, util = pcall(require, "lazy.util")
    if ok then
      util.open = function(uri)
        -- 完全に無視したい場合はこの行も削除してOK
        vim.notify("Open skipped (no desktop): " .. tostring(uri), vim.log.levels.INFO)
      end
    end
  end,
})
