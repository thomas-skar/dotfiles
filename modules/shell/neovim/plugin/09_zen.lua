local cmd = Config.new_command

-- TODO: zen mode w/o plugins :)

Config.zen_win = nil

cmd('Zen', function()
  if Config.zen_win and vim.api.nvim_win_is_valid(Config.zen_win) then
    vim.api.nvim_win_close(Config.zen_win, true)
    Config.zen_win = nil
    return
  end

  local width = math.min(80, vim.o.columns - 4)
  local height = math.floor(vim.o.lines)
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  Config.zen_win = vim.api.nvim_open_win(0, true, {
    relative = 'editor',
    width = width,
    height = height,
    row = row,
    col = col,
    style = 'minimal',
    border = 'none',
  })
end, 'Custom zen mode')
