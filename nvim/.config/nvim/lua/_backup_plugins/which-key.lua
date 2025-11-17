return {
    {
        'folke/which-key.nvim',
        event = 'VeryLazy',
        opts = {
            preset = 'helix',
            spec = {
                mode = { 'n', 'x' },
                { '<leader>c', group = ' Code' },
                { '<leader>f', group = ' Find/file' },
                { '<leader>s', group = ' Search' },
                { '<leader>t', group = ' Toggle' },
                { '<leader>g', group = ' Git' },
                { '<leader>x', group = ' Diagnostic/Qfix' },
                { '<leader>q', group = ' Quit' },
                { '<leader><tab>', group = ' Tab' },

                -- it too long
                { 'gx', desc = 'open in browser', mode = { 'n', 'v' } },

                -- hide this
                -- move to buf x
                { '<leader>1', hidden = true, mode = { 'n', 'v' } },
                { '<leader>2', hidden = true, mode = { 'n', 'v' } },
                { '<leader>3', hidden = true, mode = { 'n', 'v' } },
                { '<leader>4', hidden = true, mode = { 'n', 'v' } },
                { '<leader>5', hidden = true, mode = { 'n', 'v' } },
                { '<leader>6', hidden = true, mode = { 'n', 'v' } },
                { '<leader>7', hidden = true, mode = { 'n', 'v' } },
                { '<leader>8', hidden = true, mode = { 'n', 'v' } },
                { '<leader>9', hidden = true, mode = { 'n', 'v' } },
                { '<leader>0', hidden = true, mode = { 'n', 'v' } },
            },
        },
    },
}
