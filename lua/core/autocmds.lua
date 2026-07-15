local autocmd = vim.api.nvim_create_autocmd

autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank({ higroup = "Visual", timeout = 80 })
  end,
})

-- vim.api.nvim_create_autocmd("ColorScheme", {
--   callback = function()
--     local groups = {
--       "NormalFloat",
--       "FloatBorder",
--       "WhichKey",
--       "WhichKeyFloat",
--       "WhichKeyBorder",
--       "WhichKeyDesc",
--       "WhichKeyGroup",
--       "WhichKeySeparator",
--       "WhichKeyValue",
--     }
--
--     for _, group in ipairs(groups) do
--       vim.api.nvim_set_hl(0, group, { bg = "none" })
--     end
--   end,
-- })
--
-- vim.api.nvim_create_autocmd("VimEnter", {
--   callback = function()
--     vim.opt.guicursor = "n-v-c:block-Cursor,i:block-iCursor,r:block-Cursor"
--   end
-- })
