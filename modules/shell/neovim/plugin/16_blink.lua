local later, add, autocmd = Config.later, Config.plugins.add, Config.new_autocmd
local copilot = Config.copilot

later(function()
  local plugins = {
    { src = 'https://github.com/saghen/blink.lib' },
    { src = 'https://github.com/saghen/blink.cmp' },
    { src = 'https://github.com/rafamadriz/friendly-snippets' },
  }
  if copilot then table.insert(plugins, { src = 'https://github.com/fang2hou/blink-copilot' }) end

  add(plugins)

  ---@type blink.cmp.Config
  local opts = {}

  opts.appearance = { nerd_font_variant = 'normal' }

  opts.fuzzy = { implementation = 'prefer_rust_with_warning' }

  opts.keymap = {
    preset = 'none',
    ['<C-space>'] = { 'show', 'show_documentation', 'hide_documentation' },
    ['<CR>'] = { 'accept', 'fallback' },
    ['<S-Tab>'] = { 'snippet_backward', 'fallback' },
    ['<Up>'] = { 'select_prev', 'fallback' },
    ['<Down>'] = { 'select_next', 'fallback' },
  }

  opts.completion = {
    documentation = { auto_show = true, window = { border = 'rounded' } },
    menu = { auto_show = true, border = 'rounded', max_height = 25 },
    ghost_text = { enabled = true, show_without_selection = true },
    list = {
      selection = { preselect = true, auto_insert = false },
      cycle = { from_bottom = true, from_top = true },
    },
  }
  opts.signature = { enabled = false, window = { border = 'rounded' } }

  opts.term = { enabled = false }

  opts.snippets = { preset = 'mini_snippets' }

  opts.cmdline = {
    enabled = true,
    keymap = {
      ['<Tab>'] = { 'show_and_insert_or_accept_single', 'accept', 'fallback' },
      ['<Up>'] = { 'select_prev', 'fallback' },
      ['<Down>'] = { 'select_next', 'fallback' },
      ['<Right>'] = { 'accept', 'fallback' },
      ['<C-space>'] = { 'show', 'fallback' },
      ['<C-c>'] = { 'cancel', 'fallback' },
      ['<CR>'] = { 'select_accept_and_enter', 'fallback' },
    },
    completion = {
      menu = { auto_show = function() return vim.fn.getcmdtype() == ':' end },
      ghost_text = { enabled = true },
    },
  }

  opts.sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
    per_filetype = {
      lua = { inherit_defaults = true, 'lazydev' },
      org = { 'orgmode' },
    },
    providers = {
      cmdline = {
        -- TODO: fix conflict with mini.cmdline
        min_keyword_length = function(ctx)
          if ctx.mode == 'cmdline' and string.find(ctx.line, ' ') == nil then return 3 end
          return 0
        end,
      },
      lazydev = {
        name = 'LazyDev',
        module = 'lazydev.integrations.blink',
        score_offset = 100,
        enabled = function() return vim.bo.filetype == 'lua' end,
      },
      snippets = {
        opts = { friendly_snippets = true },
      },
      -- TODO: check if orgmode plugin is installed/ active
      orgmode = {
        name = 'Orgmode',
        module = 'orgmode.org.autocompletion.blink',
        fallbacks = { 'buffer' },
      },
    },
  }

  if copilot then
    opts.sources.default = { 'lsp', 'path', 'snippets', 'buffer', 'copilot' }
    opts.sources.providers.copilot = {
      name = 'copilot',
      module = 'blink-copilot',
      score_offset = 100,
      async = true,
      opts = {
        max_completions = 3,
      },
    }
  end

  local cmp = require 'blink.cmp'

  ---@diagnostic disable-next-line: undefined-field
  cmp.build():pwait()
  cmp.setup(opts)

  if copilot then
    autocmd('User', 'BlinkCmpMenuOpen', function() vim.b.copilot_suggestion_hidden = true end, 'Hide copilot suggestions when blink.cmp menu is open')
    autocmd('User', 'BlinkCmpMenuClose', function() vim.b.copilot_suggestion_hidden = false end, 'Show copilot suggestions again when blink.cmp menu is closed')
  end
end)
