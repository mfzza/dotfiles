return {
    {
        -- 'echasnovski/mini.nvim',
        'nvim-mini/mini.nvim',
        lazy = false,
        version = false,
        -- init = function ()
        --     require('mini.sessions').setup { autoread = true }
        -- end,
        config = function()
            require('mini.ai').setup { -- [[[
                n_lines = 500,
                custom_textobjects = {
                    o = require('mini.ai').gen_spec.treesitter { -- code block
                        a = { '@block.outer', '@conditional.outer', '@loop.outer' },
                        i = { '@block.inner', '@conditional.inner', '@loop.inner' },
                    },
                    f = require('mini.ai').gen_spec.treesitter { a = '@function.outer', i = '@function.inner' }, -- function
                    c = require('mini.ai').gen_spec.treesitter { a = '@class.outer', i = '@class.inner' }, -- class
                    t = { '<([%p%w]-)%f[^<%w][^<>]->.-</%1>', '^<.->().*()</[^/]->$' }, -- tags
                    d = { '%f[%d]%d+' }, -- digits
                    e = { -- Word with case
                        { '%u[%l%d]+%f[^%l%d]', '%f[%S][%l%d]+%f[^%l%d]', '%f[%P][%l%d]+%f[^%l%d]', '^[%l%d]+%f[^%l%d]' },
                        '^().*()$',
                    },
                    u = require('mini.ai').gen_spec.function_call(), -- u for "Usage"
                    U = require('mini.ai').gen_spec.function_call { name_pattern = '[%w_]' }, -- without dot in function name
                },
            } -- ]]]
            require('mini.align').setup { mappings = { start = '' } }
            require('mini.move').setup { -- [[[
                mappings = {
                    -- Move visual selection in Visual mode. Defaults are Alt (Meta) + hjkl.
                    left = '<M-S-h>',
                    right = '<M-S-l>',
                    down = '<M-S-j>',
                    up = '<M-S-k>',

                    -- M-Sove current line in Normal mode
                    line_left = '<M-S-h>',
                    line_right = '<M-S-l>',
                    line_down = '<M-S-j>',
                    line_up = '<M-S-k>',
                },
            } -- ]]]
            require('mini.splitjoin').setup()
            require('mini.pairs').setup { -- [[[
                modes = { insert = true, command = true, terminal = false },
                -- skip autopair when next character is one of these
                skip_next = [=[[%w%%%'%[%"%.%`%$]]=],
                -- skip autopair when the cursor is inside these treesitter nodes
                skip_ts = { 'string' },
                -- skip autopair when next character is closing pair
                -- and there are more closing pairs than opening pairs
                skip_unbalanced = true,
                -- better deal with markdown code blocks
                markdown = true,
            } -- ]]]
            require('mini.surround').setup { -- [[[
                mappings = {
                    add = 'gsa', -- Add surrounding in Normal and Visual modes
                    delete = 'gsd', -- Delete surrounding
                    find = 'gsf', -- Find surrounding (to the right)
                    find_left = 'gsF', -- Find surrounding (to the left)
                    highlight = 'gsh', -- Highlight surrounding
                    replace = 'gsr', -- Replace surrounding
                    update_n_lines = 'gsn', -- Update `n_lines`
                },
            } -- ]]]
            require('mini.bracketed').setup()
            require('mini.clue').setup { -- [[[
                triggers = {
                    -- Leader triggers
                    { mode = 'n', keys = '<leader>' },
                    { mode = 'x', keys = '<leader>' },
                    { mode = 'n', keys = '[' },
                    { mode = 'x', keys = '[' },
                    { mode = 'n', keys = ']' },
                    { mode = 'x', keys = ']' },

                    { mode = 'n', keys = '\\' },

                    -- Built-in completion
                    { mode = 'i', keys = '<C-x>' },

                    -- `g` key
                    { mode = 'n', keys = 'g' },
                    { mode = 'x', keys = 'g' },

                    -- Marks
                    { mode = 'n', keys = '`' },
                    { mode = 'n', keys = "'" },
                    { mode = 'x', keys = "'" },
                    { mode = 'x', keys = '`' },

                    -- Registers
                    { mode = 'n', keys = '"' },
                    { mode = 'x', keys = '"' },
                    { mode = 'i', keys = '<C-r>' },
                    { mode = 'c', keys = '<C-r>' },

                    -- Window commands
                    { mode = 'n', keys = '<C-w>' },

                    -- `z` key
                    { mode = 'n', keys = 'z' },
                    { mode = 'x', keys = 'z' },


                    -- toolong
                    { mode = 'n', keys = 'gx', desc = 'Open URI' },
                },

                clues = {
                    { mode = 'n', keys = 'gs', desc = 'SURROUND' },
                    { mode = 'n', keys = '<Leader>c', desc = '󰘦 Code' },
                    { mode = 'n', keys = '<Leader>f', desc = ' Find/File' },
                    { mode = 'n', keys = '<Leader>g', desc = '󰊢 Git' },
                    { mode = 'n', keys = '<Leader>gz', desc = 'la[z]ygit' },
                    { mode = 'n', keys = '<Leader>q', desc = '󰆓 Session' },
                    { mode = 'n', keys = '<Leader>s', desc = ' Search' },
                    { mode = 'n', keys = '<Leader>sv', desc = ' eo[v]im' },
                    { mode = 'n', keys = '<Leader>x', desc = ' Diagnostic/Qfix' },
                    { mode = 'n', keys = '<Leader><tab>', desc = ' Tab' },
                    require('mini.clue').gen_clues.g(),
                    require('mini.clue').gen_clues.builtin_completion(),
                    require('mini.clue').gen_clues.marks(),
                    require('mini.clue').gen_clues.registers(),
                    require('mini.clue').gen_clues.windows(),
                    require('mini.clue').gen_clues.z(),
                },
                window = { delay = 300, config = { width = 'auto', border = 'double' } },
            } -- ]]]
            -- require('mini.diff').setup { -- [[[
            --     view = { style = 'sign', signs = { add = '+', change = '~', delete = '-' } },
            --     mappings = {
            --         apply = '<leader>ga',
            --         reset = '<leader>gr',
            --         textobject = '<leader>gh',
            --     },
            -- } -- ]]]
            -- require('mini.git').setup()
            require('mini.sessions').setup { autoread = true }
            require('mini.cursorword').setup()
            require('mini.icons').setup()
            require('mini.trailspace').setup()

            vim.g.minicursorword_disable = true
        end,

        keys = { -- [[[
            { '<leader>qs', '<cmd>lua MiniSessions.select()<cr>', desc = 'Select Session' },
            -- { '\\g', '<cmd>lua MiniDiff.toggle_overlay()<cr>', desc = 'Toggle diff overlay' },
            -- { '\\G', '<cmd>lua MiniDiff.toggle()<cr>', desc = 'Toggle diff' },
            {
                '<leader>e',
                function()
                    if not MiniFiles.close() then
                        MiniFiles.open(vim.api.nvim_buf_get_name(0))
                    end
                end,
                desc = '[e]xplore (cwd)',
            },
            {
                '<leader>E',
                function(...)
                    if not MiniFiles.close() then
                        MiniFiles.open(...)
                    end
                end,
                desc = '[E]xplore (root)',
            },
        }, -- ]]]
    },
}
-- vim: foldmethod=marker foldlevel=0 foldmarker=[[[,]]]
