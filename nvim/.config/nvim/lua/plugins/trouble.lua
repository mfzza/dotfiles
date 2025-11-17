return {
    {
        'folke/trouble.nvim',
        lazy = true,
        cmd = { 'Trouble' },
        opts = {},
        keys = {
            { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Trouble: Diagnostics (workspace)' },
            { '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', desc = 'Trouble: Diagnostics (buffer)' },
            { '<leader>cs', '<cmd>Trouble symbols toggle focus=false<cr>', desc = 'Trouble: [c]ode [s]ymbols' },
            { '<leader>cl', '<cmd>Trouble lsp toggle focus=false win.position=right<cr>', desc = 'Trouble: [c]ode [l]ist def/def ...' },
            { '<leader>xL', '<cmd>Trouble loclist toggle<cr>', desc = 'Trouble: [L]ocation List' },
            { '<leader>xQ', '<cmd>Trouble qflist toggle<cr>', desc = 'Trouble: [Q]uickfix List' },
            {
                '[q',
                function()
                    if require('trouble').is_open() then
                        require('trouble').prev { skip_groups = true, jump = true }
                    else
                        local ok, err = pcall(vim.cmd.cprev)
                        if not ok then
                            vim.notify(err, vim.log.levels.ERROR)
                        end
                    end
                end,
                desc = 'Previous Trouble/Quickfix Item',
            },
            {
                ']q',
                function()
                    if require('trouble').is_open() then
                        require('trouble').next { skip_groups = true, jump = true }
                    else
                        local ok, err = pcall(vim.cmd.cnext)
                        if not ok then
                            vim.notify(err, vim.log.levels.ERROR)
                        end
                    end
                end,
                desc = 'Next Trouble/Quickfix Item',
            },
        },
    },
}
