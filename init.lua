-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- 非対話用に mise path を通す
local mise_shims = (vim.env.MISE_DATA_DIR or (vim.env.HOME .. "/.local/share/mise")) .. "/shims"
if not vim.env.PATH:find(mise_shims, 1, true) then
  vim.env.PATH = mise_shims .. ":" .. vim.env.PATH
end
