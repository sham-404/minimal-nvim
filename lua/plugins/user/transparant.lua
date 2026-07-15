return {
  "xiyaowong/transparent.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("transparent").setup({
      extra_groups = {
        "NormalFloat",
        "FloatBorder",
        "WhichKey",
        "WhichKeyFloat",
        "WhichKeyBorder",
        "WhichKeyDesc",
        "WhichKeyGroup",
        "WhichKeySeparator",
        "WhichKeyValue",
      },
    })
  end,
}
