return {
    'lewis6991/gitsigns.nvim',
    config = function()
        require('gitsigns').setup {
            signs = {
                add = { text = '+' },
                change = { text = '~' },
                delete = { text = '_' },
                topdelete = { text = '‾' },
                changedelete = { text = '~' },
            },
            on_attach = function(bufnr)
                local gitsigns = require 'gitsigns'

                local function map(mode, l, r, opts)
                    opts = opts or {}
                    opts.buffer = bufnr
                    vim.keymap.set(mode, l, r, opts)
                end

                -- Navigation
                map('n', ']c', function()
                    if vim.wo.diff then
                        vim.cmd.normal { ']c', bang = true }
                    else
                        gitsigns.nav_hunk 'next'
                    end
                end)

                map('n', '[c', function()
                    if vim.wo.diff then
                        vim.cmd.normal { '[c', bang = true }
                    else
                        gitsigns.nav_hunk 'prev'
                    end
                end)

                -- Actions
                map('n', '<leader>hs', gitsigns.stage_hunk, { desc = '[h]unk [s]tage' })
                map('n', '<leader>hr', gitsigns.reset_hunk, { desc = '[h]unk [r]eset' })

                map('v', '<leader>hs', function()
                    gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' }
                end, { desc = '[h]unk [s]tage' })

                map('v', '<leader>hr', function()
                    gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' }
                end, { desc = '[h]unk [r]eset' })

                map('n', '<leader>hS', gitsigns.stage_buffer, { desc = '[h]unk [S]tage buffer' })
                map('n', '<leader>hR', gitsigns.reset_buffer, { desc = '[h]unk [R]eset buffer' })
                map('n', '<leader>hp', gitsigns.preview_hunk, { desc = '[h]unk [p]review' })
                map('n', '<leader>hi', gitsigns.preview_hunk_inline, { desc = '[h]unk preview [i]nline' })

                map('n', '<leader>hb', function()
                    gitsigns.blame_line { full = true }
                end, { desc = '[h]unk [b]lame' })

                map('n', '<leader>hd', gitsigns.diffthis, { desc = '[h]unk [d]iff' })

                map('n', '<leader>hD', function()
                    gitsigns.diffthis '~'
                end, { desc = '[h]unk [D]iff buffer' })

                map('n', '<leader>hQ', function()
                    gitsigns.setqflist 'all'
                end, { desc = '[h]unk [q]uickfix' })
                map('n', '<leader>hq', gitsigns.setqflist, { desc = '[h]unk [q]uickfix' })

                -- Toggles
                map('n', '\\b', gitsigns.toggle_current_line_blame, { desc = 'Toggle blame' })
                map('n', '\\g', gitsigns.toggle_word_diff, { desc = 'Toggle git diff' })

                -- Text object
                map({ 'o', 'x' }, 'ih', gitsigns.select_hunk)
            end,
        }
    end,
}
