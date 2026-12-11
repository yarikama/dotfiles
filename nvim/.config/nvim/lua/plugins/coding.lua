return {
  {
    "saghen/blink.cmp",
    opts = {
      -- 選單打開時不要自動選第一項：這樣按 Tab 縮排時不會誤接受補全
      -- （之前誤接受的補全會在檔案頂端偷加 import）
      completion = { list = { selection = { preselect = false } } },
      keymap = {
        preset = "default",
        -- 'none' 會關閉預設的 Enter 補全行為
        ["<CR>"] = { "fallback" }, -- 讓 Enter 回歸原本功能（換行）

        -- Tab 只接受你用 Ctrl-n / Ctrl-p 選中的那一項；沒選就是一般的 Tab（縮排）
        ["<Tab>"] = { "accept", "fallback" },
      },
    },
  },
}
