return {
    {
        'stevearc/oil.nvim',
        enabled = false,
        lazy = false,
        opts = {
            win_options = { signcolumn = 'yes:2' },
            columns = {
                'icon',
                -- "permissions",
                -- "size",
                'mtime',
            },
            keymaps = {
                ['<A-l>'] = 'actions.select',
                ['<A-h>'] = 'actions.parent',
                ['q'] = 'actions.close',
            },
        },
        keys = { { '<leader>e', '<CMD>Oil<CR>', desc = '[e]xplore parent dir' }, { '<leader>E', '<CMD>Oil .<CR>', desc = '[E]xplore root dir' } },
        -- Optional dependencies
        dependencies = { 'nvim-tree/nvim-web-devicons', { 'refractalize/oil-git-status.nvim', config = true } },
    },

    -- remove this plugin if it already implemented on oil.nvim
    -- https://github.com/stevearc/oil.nvim/issues/85
}
