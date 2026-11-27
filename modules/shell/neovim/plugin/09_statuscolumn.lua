if Config.statuscolumn ~= 'custom' then return end

local now, map, cmd, autocmd = Config.now, Config.map, Config.new_command, Config.new_autocmd

now(function()
  local default = '%l '
  vim.o.statuscolumn = default

  -- Config.zen = false
  --
  -- local function toggle()
  --   Config.zen = not Config.zen
  --   if not Config.zen then vim.o.statuscolumn = default end
  -- end

  -- map('n', '<leader>zm', toggle, 'Toggle zen mode')
  -- cmd('Zen', toggle, 'Toggle zen mode')

  -- DOCS: https://simondalvai.org/blog/neovim-center-buffer/
  -- autocmd({ 'BufEnter', 'BufWinEnter', 'BufWinLeave', 'WinEnter', 'WinLeave', 'WinResized', 'VimResized' }, '*', function()
  --   if not Config.zen then return end
  --   local winwidth = vim.api.nvim_win_get_width(0)
  --   if winwidth > (227 / 2) then
  --     vim.o.statuscolumn = string.rep(' ', (227 - 100) / 2) .. default
  --   else
  --     vim.o.statuscolumn = default
  --   end
  -- end, 'Zen mode')
end)
