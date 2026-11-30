-- DOCS: https://nvim-orgmode.github.io/configuration

local later, add = Config.later, Config.plugins.add

-- TODO: orgmode changes cwd ?

later(function()
  add { 'https://github.com/nvim-orgmode/orgmode' }

  require('orgmode').setup {
    org_agenda_files = '~/orgmode/**/*',
    org_default_notes_file = '~/orgmode/default.org',
    org_todo_keywords = { 'TODO', '|', 'DONE', 'OK' },
    win_border = 'rounded',
    calendar_week_start_day = 1, -- monday
    mappings = {
      global = {
        -- TODO: <leader>om ?
        org_agenda = '<leader>oa',
        org_capture = '<leader>oc',
      },
    },
  }

  vim.lsp.enable 'org'
end)
