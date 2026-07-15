local M = {}

function M.bufferline()
  local s = ""
  local buffers = vim.fn.getbufinfo({ buflisted = 1 })
  local current = vim.api.nvim_get_current_buf()

  for _, buf in ipairs(buffers) do
    local name = vim.fn.fnamemodify(buf.name, ":t")
    if name == "" then
      name = "[No Name]"
    end

    local modified = buf.changed == 1 and "  +" or ""

    if buf.bufnr == current then
      s = s .. "%#TabLineSel#"
    else
      s = s .. "%#TabLine#"
    end

    s = s .. "  " .. name .. modified .. "  "
  end

  s = s .. "%#TabLineFill#%="

  return s
end

return M
