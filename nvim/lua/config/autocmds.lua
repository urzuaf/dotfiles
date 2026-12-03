-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Automatically reload buffers modified externally by AI agents in real time
local autoreload_timer = vim.uv.new_timer()
if autoreload_timer then
  autoreload_timer:start(
    1000,
    1000,
    vim.schedule_wrap(function()
      if vim.fn.getcmdwintype() == "" and vim.fn.mode() ~= "c" then
        vim.cmd("silent! checktime")
      end
    end)
  )

  vim.api.nvim_create_autocmd("VimLeavePre", {
    callback = function()
      if autoreload_timer and not autoreload_timer:is_closing() then
        autoreload_timer:stop()
        autoreload_timer:close()
      end
    end,
  })
end
