-- DOCS: https://nvim-orgmode.github.io/configuration

local later, add = Config.later, Config.plugins.add

-- TODO: orgmode changes cwd ?

later(function()
  add { 'https://github.com/nvim-orgmode/orgmode', 'https://github.com/nvim-orgmode/org-bullets.nvim' }

  require('orgmode').setup {
    org_agenda_files = '~/org/**/*',
    org_default_notes_file = '~/org/refile.org',

    org_todo_keywords = { 'TODO(t)', 'NEXT(n)', '|', 'DONE(d)', 'OK(o)' },

    win_split_mode = 'float',
    win_border = 'rounded',

    org_startup_folded = 'showeverything',
    org_hide_leading_stars = true,
    org_startup_indented = true,
    org_adapt_indentation = true,

    org_capture_templates = {
      t = {
        description = 'Todo',
        template = '* TODO %?\n  %u',
        target = '~/org/todo.org',
      },
    },

    org_agenda_custom_commands = {},

    mappings = {
      org_return_uses_meta_return = true,
      global = {
        org_capture = '<leader>oc',
        org_agenda = '<leader>oa',
      },
    },
  }

  require('org-bullets').setup {}

  vim.lsp.enable 'org'
end)
