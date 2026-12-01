---@param modes string|string[]
---@param keys string
---@param action string|function
---@param desc string
---@param opts? vim.keymap.set.Opts
---@see vim.keymap.set
Config.map = function(modes, keys, action, desc, opts)
  local o = { desc = desc }
  vim.keymap.set(modes, keys, action, vim.tbl_extend('keep', o, opts or {}))
end

---@type integer
---@see vim.api.nvim_create_augroup
Config.augroup = vim.api.nvim_create_augroup('custom', { clear = true })

---@param event vim.api.keyset.events|vim.api.keyset.events[]
---@param pattern string|string[]
---@param callback fun(args: vim.api.keyset.create_autocmd.callback_args): boolean?
---@param desc string
---@param opts? vim.api.keyset.create_autocmd
---@return integer
---@see vim.api.nvim_create_autocmd
Config.new_autocmd = function(event, pattern, callback, desc, opts)
  local o = { desc = desc, group = Config.augroup, pattern = pattern, callback = callback }
  return vim.api.nvim_create_autocmd(event, vim.tbl_extend('keep', o, opts or {}))
end

---@param name string
---@param callback string|fun(args: vim.api.keyset.create_user_command.command_args)
---@param desc string
---@param opts? vim.api.keyset.user_command
---@see vim.api.nvim_create_user_command
Config.new_command = function(name, callback, desc, opts)
  local o = { desc = desc }
  vim.api.nvim_create_user_command(name, callback, vim.tbl_extend('keep', o, opts or {}))
end

-- Plugin functions
local P = {}

---@param specs (string|vim.pack.Spec)[]
---@param opts? vim.pack.keyset.add
---@see vim.pack.add
P.add = function(specs, opts) vim.pack.add(specs, opts) end

---@param plugin_name string
---@param kinds string[]
---@param callback fun(data?: any)
---@param desc string
P.onchange = function(plugin_name, kinds, callback, desc)
  Config.new_autocmd('PackChanged', '*', function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if not (name == plugin_name and vim.tbl_contains(kinds, kind)) then return end
    if not ev.data.active then vim.cmd.packadd(plugin_name) end
    callback(ev.data)
  end, desc)
end

---@param plugin_name string
---@return boolean
P.get = function(plugin_name)
  local plugins = vim.pack.get { plugin_name }
  return #plugins > 0 or false
end

---@param plugin_name string
---@return boolean
P.is_active = function(plugin_name)
  local plugins = vim.pack.get { plugin_name }
  return #plugins > 0 and plugins[1].active or false
end

P.open_tree = function() end
P.open_file_explorer = function() end

Config.plugins = P

-- mini
Config.plugins.add { 'https://github.com/nvim-mini/mini.nvim' }
local misc = require 'mini.misc'

---Execute function _now_
---@param f function
Config.now = function(f) misc.safely('now', f) end

---Execute function _later_
---@param f function
Config.later = function(f) misc.safely('later', f) end

---Execute function _now_ or _later_
Config.maybe = vim.fn.argc(-1) > 0 and Config.now or Config.later

---Execute function @ event
---@param ev string
---@param f function
Config.on_event = function(ev, f) misc.safely('event:' .. ev, f) end

---Execute function @ filetype
---@param ft string
---@param f function
Config.on_filetype = function(ft, f) misc.safely('filetype:' .. ft, f) end

-- Helper functions
local H = {}

---Get all buffer ids for buffers where "buflisted" is true
---@return integer[]
---@see vim.api.nvim_list_bufs
H.listed_buffer_ids = function()
  return vim.tbl_filter(function(buf_id) return vim.bo[buf_id].buflisted end, vim.api.nvim_list_bufs())
end

Config.helpers = H
