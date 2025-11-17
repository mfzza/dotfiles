return {
    {
        'nvim-orgmode/orgmode',
        event = 'VeryLazy',
        dependencies = {
            {
                'akinsho/org-bullets.nvim',
                config = function()
                    require('org-bullets').setup {
                        concealcursor = true,
                    }
                end,
            },
        },
        ft = { 'org' },
        config = function()
            -- Setup orgmode
            require('orgmode').setup {
                org_agenda_files = '~/Documents/orgfiles/**/*',
                org_default_notes_file = '~/Documents/orgfiles/refile.org',
                org_hide_emphasis_markers = true,
            }
            vim.api.nvim_create_autocmd('FileType', {
                pattern = 'org',
                callback = function()
                    vim.keymap.set('i', '<S-CR>', '<cmd>lua require("orgmode").action("org_mappings.meta_return")<CR>', {
                        silent = true,
                        buffer = true,
                    })
                end,
            })
        end,
    },
}
