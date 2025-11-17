return {
    {
        'j-morano/buffer_manager.nvim',
        dependencies = 'nvim-lua/plenary.nvim',
        lazy = true,
        opts = {
            line_keys = '1234567890',
            select_menu_item_commands = {
                v = { key = '<C-v>', command = 'vsplit' },
                h = { key = '<C-h>', command = 'split' },
            },
            focus_alternate_buffer = false,
            short_file_names = false,
            short_term_names = true,
            loop_nav = true,
        },
        keys = {
            { '<leader><space>', function() require('buffer_manager.ui').toggle_quick_menu() end, desc = 'buffer manager', },
            { ']b', function() require('buffer_manager.ui').nav_next() end, desc = 'next buffer', },
            { '[b', function() require('buffer_manager.ui').nav_prev() end, desc = 'prev buffer', },
            { '<leader>1', function() require('buffer_manager.ui').nav_file(1) end },
            { '<leader>2', function() require('buffer_manager.ui').nav_file(2) end },
            { '<leader>3', function() require('buffer_manager.ui').nav_file(3) end },
            { '<leader>4', function() require('buffer_manager.ui').nav_file(4) end },
            { '<leader>5', function() require('buffer_manager.ui').nav_file(5) end },
            { '<leader>6', function() require('buffer_manager.ui').nav_file(6) end },
            { '<leader>7', function() require('buffer_manager.ui').nav_file(7) end },
            { '<leader>8', function() require('buffer_manager.ui').nav_file(8) end },
            { '<leader>9', function() require('buffer_manager.ui').nav_file(9) end },
            { '<leader>0', function() require('buffer_manager.ui').nav_file(0) end },
        },
    },
}
