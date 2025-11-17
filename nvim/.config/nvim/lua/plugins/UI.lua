-- Unnecessary but cool plugins

-- disable all
-- if true then return {} end

return {
    -- LIST PLUGIN
    { 'mvllow/modes.nvim', cond = true },
    { 'nvim-zh/colorful-winsep.nvim', cond = false },
    { 'eandrju/cellular-automaton.nvim', cond = true },
    { 'rachartier/tiny-glimmer.nvim', cond = false },
    { 'chrisgrieser/nvim-origami', cond = false },
    { 'm4xshen/hardtime.nvim', cond = true },
    { 'jake-stewart/auto-cmdheight.nvim', cond = false },


    -- CONFIG
    {
        'mvllow/modes.nvim',
        version = '*',
        config = function()
            require('modes').setup {
                line_opacity = 0.15,
                set_cursorline = true,
            }
        end,
    },

    {
        'nvim-zh/colorful-winsep.nvim',
        config = true,
        event = { 'WinLeave' },
    },

    { 'eandrju/cellular-automaton.nvim' },

    {
        'rachartier/tiny-glimmer.nvim',
        event = 'VeryLazy',
        opts = {
            overwrite = {
                search = { enabled = true },
                undo = { enabled = true },
                redo = { enabled = true },
                -- your configuration
            },
        },
    },

    {
        'chrisgrieser/nvim-origami',
        event = 'VeryLazy',
        opts = {},

        -- recommended: disable vim's auto-folding
        init = function()
            vim.opt.foldlevel = 99
            vim.opt.foldlevelstart = 99
        end,
    },

    {
        'm4xshen/hardtime.nvim',
        lazy = true,
        keys = { { '\\\\', '<cmd>Hardtime toggle<cr>', desc = 'toggle hardtime' } },
        dependencies = { 'MunifTanjim/nui.nvim' },
        opts = {},
    },

    {
        'jake-stewart/auto-cmdheight.nvim',
        lazy = false,
        opts = {
            -- max cmdheight before displaying hit enter prompt.
            max_lines = 5,

            -- number of seconds until the cmdheight can restore.
            duration = 2,

            -- whether key press is required to restore cmdheight.
            remove_on_key = true,

            -- always clear the cmdline after duration and key press.
            -- by default it will only happen when cmdheight changed.
            clear_always = false,
        },
    },
}
