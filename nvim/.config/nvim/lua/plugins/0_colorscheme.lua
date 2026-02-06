-- vim: foldmethod=marker foldlevel=0
---@diagnostic disable: missing-fields

-- {{{ TOGGLE TRANSPARENT FUNCTION

-- handle transparent toggle on plugin level, some colorscheme handle transparent differently
-- so i use this variable instead for tracking transparent value
vim.g.transparent_background = false

local toggleTransparent = function()
    -- === NEOVIDE ===
    if vim.g.neovide then
        vim.g.neovide_opacity = vim.g.neovide_opacity == 1 and 0.8 or 1
        -- early return so it wont change transparency on plugin
        return
    end

    -- === NEOVIM ===
    local colorscheme = vim.g.colors_name or 'default'
    vim.g.transparent_background = not vim.g.transparent_background

    -- === LACKLUSTER ===
    if colorscheme == 'lackluster' then
        -- shouldnt be used with transparent
        return

        -- === EVERFOREST ===
    elseif colorscheme == 'everforest' then
        -- require('everforest').setup { transparent_background_level = vim.g.transparent_background and 2 or 0 }
        vim.g.everforest_transparent_background = vim.g.transparent_background and 2 or 0
        vim.cmd.colorscheme(colorscheme)

        -- === MODUS ===
    elseif colorscheme == 'modus' then
        require('modus-themes').load { transparent = vim.g.transparent_background }

        -- === PINE ===
    elseif colorscheme == 'rose-pine' then
        require('rose-pine').setup { styles = { transparency = vim.g.transparent_background } }
        vim.cmd.colorscheme(colorscheme)

        -- fallback (unspecified colorscheme)
    else
        vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' })
        vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'none' })
    end
end

vim.api.nvim_create_user_command('ToggleTransparent', toggleTransparent, { desc = 'Toggle Transparent' })

-- }}} TOGGLE TRANSPARENT FUNCTION

return {
    -- list of colorscheme
    { 'slugbyte/lackluster.nvim', priority = 1000, lazy = true },
    { 'rose-pine/neovim', priority = 1000, lazy = true, name = 'rose-pine' },
    { 'p00f/alabaster.nvim', priority = 1000, lazy = true },
    { 'navarasu/onedark.nvim', priority = 1000, lazy = true },
    { 'miikanissi/modus-themes.nvim', priority = 1000, lazy = true },
    { 'vague2k/vague.nvim', priority = 1000, lazy = true },
    { 'everviolet/nvim', priority = 1000, name = 'evergarden', lazy = true },
    -- { 'neanias/everforest-nvim', priority = 1000, lazy = false },
    { 'sainnhe/everforest', priority = 1000, lazy = false },

    -- CONFIG
    {
        'p00f/alabaster.nvim',
        config = function()
            vim.o.termguicolors = true
            vim.g.alabaster_dim_comments = true
            vim.cmd.colorscheme 'alabaster'
        end,
    },

    {
        'slugbyte/lackluster.nvim',
        config = function()
            -- vim.cmd.colorscheme 'lackluster'
            -- vim.cmd.colorscheme 'lackluster-hack'
            vim.cmd.colorscheme 'lackluster-mint'
        end,
    },

    {
        'rose-pine/neovim',
        config = function()
            require('rose-pine').setup {
                dim_inactive_windows = true,
            }
            vim.cmd 'colorscheme rose-pine'
        end,
    },

    -- {
    --     'neanias/everforest-nvim',
    --     config = function()
    --         require('everforest').setup {
    --             vim.cmd.colorscheme 'everforest',
    --             background = 'Hard',
    --             diagnostic_text_highlight = true,
    --             -- dim_inactive_windows = true,
    --             dim_inactive_windows = false,
    --             diagnostic_line_highlight = true,
    --             -- on_highlights = function(hl)
    --             --     -- hl.Visual = {  bg = '#7c7a72' }
    --             --     hl.Visual = { bg = '#8c4d4f' }
    --             -- end,
    --         }
    --     end,
    -- },

    {
        'navarasu/onedark.nvim',
        config = function()
            require('onedark').setup {
                style = 'darker',
            }
            require('onedark').load()
        end,
    },

    {
        'miikanissi/modus-themes.nvim',
        config = function()
            require('modus-themes').setup {
                -- variant = 'tritanopia'
                variant = 'deuteranopia',

                -- variant = 'tinted'
            }
            vim.cmd 'colorscheme modus'
        end,
    },

    {
        'vague2k/vague.nvim',
        config = function()
            require('vague').setup {}
            vim.o.termguicolors = true
            vim.cmd 'colorscheme vague'
        end,
    },

    {
        'everviolet/nvim',
        config = function()
            vim.cmd.colorscheme 'evergarden'
        end,
        opts = {
            theme = {
                variant = 'fall', -- 'winter'|'fall'|'spring'|'summer'
                accent = 'green',
            },
            editor = {
                transparent_background = false,
                sign = { color = 'none' },
                float = {
                    color = 'mantle',
                    solid_border = false,
                },
                completion = {
                    color = 'surface0',
                },
            },
        },
    },

    {
    'sainnhe/everforest',
        config = function()
            vim.g.everforest_dim_inactive_windows = true
            -- vim.g.everforest_transparent_background = 2
            vim.g.everforest_background = 'hard'
            vim.g.everforest_enable_italic = true
            -- vim.g.everforest_sign_column_background = 'none'
            vim.g.everforest_float_style = 'blend'
            vim.g.everforest_inlay_hints_background = 'dimmed'
            vim.cmd.colorscheme 'everforest'
        end,

    },
}
