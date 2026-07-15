-- 1. Bootstrap Lazy
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
vim.g.netrw_banner = 0

vim.o.showtabline = 2
vim.o.tabline = "%!v:lua.require('utils.tabline').bufferline()"

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 2. Load core settings
require("core")

-- 3. Fix PATH (optional)
vim.env.PATH = vim.env.PATH .. ":" .. vim.fn.expand("~/.cargo/bin")

-- 4. Load plugins using Lazy
require("lazy").setup({
  { import = "plugins" },
  { import = "plugins.user" },
})

vim.opt.termguicolors = true

vim.cmd("colorscheme material-deep-ocean")

-- Wait until colorscheme finishes, then clear backgrounds
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    local groups = {
      "Normal",
      "NormalNC",
      "EndOfBuffer",
      "NormalFloat",
      "FloatBorder",
      "SignColumn",
      "FoldColumn",
      "StatusLine",
      "StatusLineNC",
    }
    for _, group in ipairs(groups) do
      vim.api.nvim_set_hl(0, group, { bg = "none" })
    end
  end,
})

if vim.g.neovide then
  vim.g.neovide_scale_factor = 1
  vim.g.neovide_opacity = 0.95
  vim.g.neovide_background_color = "#0f1117"
  vim.g.neovide_cursor_animation_length = 0.05
  vim.g.neovide_cursor_trail_size = 0.17
  vim.g.neovide_refresh_rate = 60

  --vim.o.guifont = "CaskaydiaCove_NF:h9"
  --vim.o.guifont = "Consolas:h10"
  vim.o.guifont = "Consolas,FiraCode Nerd Font:h9.5"
  vim.g.neovide_font_hinting = "slight"
  vim.g.neovide_font_edging = "subpixelantialias"

  vim.g.neovide_disable_ligatures = true
end
