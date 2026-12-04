-- spider は Lua のバイト単位のパターンで単語を探すため、日本語 (マルチバイト文字) を
-- 単語として認識せず、日本語の部分を丸ごと飛ばして次の英数字 (しばしば次の行) まで進む。
-- そこで spider で移動したあと、元の位置から移動先までの間に日本語の区切りがあれば
-- そちらで止める。区切りは Vim 標準の w と同じく文字の種類 (ひらがな・カタカナ・漢字・
-- 全角記号) が変わる位置と、同じ種類が続くときは最大 MAX_CJK_RUN 文字ごと。

local MAX_CJK_RUN = 10

local function getline(row)
  return vim.api.nvim_buf_get_lines(0, row - 1, row, true)[1]
end

-- charclass(): 0 空白, 1 記号, 2 英数字, 3 絵文字, それ以外は Unicode の文字種
-- (ひらがな 0x3040, カタカナ 0x30a0, 漢字 0x4e00 など)
local function is_cjk(class)
  return class >= 0x100
end

-- 行の各文字の { byte列 (0始まり), 文字種 } の一覧
local function chars_of(line)
  local chars = {}
  local starts = vim.str_utf_pos(line)
  for i, s in ipairs(starts) do
    local e = (starts[i + 1] or (#line + 1)) - 1
    chars[i] = { col = s - 1, class = vim.fn.charclass(line:sub(s, e)) }
  end
  return chars
end

-- from から to (spider の移動先, 含まない) までの間で最初の日本語の区切り
local function cjk_stop_forward(from, to)
  for row = from[1], to[1] do
    local prev, steps = nil, 0
    for _, ch in ipairs(chars_of(getline(row))) do
      if row == to[1] and ch.col >= to[2] then
        break
      end
      if row == from[1] and ch.col <= from[2] then
        prev = ch.class
      else
        steps = steps + 1
        if is_cjk(ch.class) and (ch.class ~= prev or steps >= MAX_CJK_RUN) then
          return { row, ch.col }
        end
        prev = ch.class
      end
    end
  end
end

-- from から to (spider の移動先, 含まない) まで後ろ向きに見て最初の日本語の区切り
-- (日本語の連なりの先頭、または同じ種類が MAX_CJK_RUN 文字続いた位置)
local function cjk_stop_backward(from, to)
  for row = from[1], to[1], -1 do
    local chars = chars_of(getline(row))
    local steps = 0
    for i = #chars, 1, -1 do
      local ch = chars[i]
      if row == to[1] and ch.col <= to[2] then
        break
      end
      if not (row == from[1] and ch.col >= from[2]) then
        steps = steps + 1
        local prev = chars[i - 1]
        if is_cjk(ch.class) and (not prev or prev.class ~= ch.class or steps >= MAX_CJK_RUN) then
          return { row, ch.col }
        end
      end
    end
  end
end

local function before(a, b)
  return a[1] < b[1] or (a[1] == b[1] and a[2] < b[2])
end

local function motion(key)
  local spider = require("spider")
  -- カウント付きは spider に任せる (spider が vim.v.count1 を直接読むため)
  if vim.v.count > 1 then
    return spider.motion(key)
  end

  local forward = key == "w"
  local mode_before = vim.api.nvim_get_mode().mode
  local from = vim.api.nvim_win_get_cursor(0)
  spider.motion(key)
  local to = vim.api.nvim_win_get_cursor(0)

  -- spider が移動先を見つけられなかった (動かなかった) ときはバッファの端まで探す
  if to[1] == from[1] and to[2] == from[2] then
    if forward then
      to = { vim.api.nvim_buf_line_count(0), math.huge }
    else
      to = { 1, -1 }
    end
  end

  local stop = forward and cjk_stop_forward(from, to) or cjk_stop_backward(from, to)
  if not stop then
    return
  end
  if forward and not before(stop, to) then
    return
  end

  -- オペレータ待ちで spider が行末対策に `v` (含む) へ切り替えていたら 1 文字手前にする
  local mode_after = vim.api.nvim_get_mode().mode
  if mode_before == "no" and mode_after == "nov" and stop[2] > 0 then
    -- stop[2] (0始まり) は 1始まりでは直前の文字の最終バイト
    stop[2] = stop[2] - 1 + vim.str_utf_start(getline(stop[1]), stop[2])
  end

  vim.api.nvim_win_set_cursor(0, stop)
end

return {
  {
    "chrisgrieser/nvim-spider",
    lazy = false,
    keys = {
      {
        "<S-l>",
        function()
          motion("w")
        end,
        mode = { "n", "o", "x" },
        desc = "Smart word forward (with Japanese)",
      },
      {
        "<S-h>",
        function()
          motion("b")
        end,
        mode = { "n", "o", "x" },
        desc = "Smart word backward (with Japanese)",
      },
    },
  },
}
