return {
    {
        'folke/zen-mode.nvim',
        lazy = true,
        cmd = 'ZenMode',
        opts = {
            plugins = {
                options = {
                    laststatus = 0,
                },
                tmux = { enabled = true },
                wezterm = { enabled = true },
            },
        },
        keys = { { '<leader>tz', '<CMD>ZenMode<CR>', desc = '[t]oggle [z]en Mode' } },
    },
}
