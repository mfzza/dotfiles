vim.opt.completeopt = { 'menu', 'menuone', 'noselect', 'noinsert' }
return {
    'saghen/blink.cmp',
    -- optional: provides snippets for the snippet source
    dependencies = { 'rafamadriz/friendly-snippets', 'folke/lazydev.nvim' },
    version = '1.*',
    -- event = 'InsertEnter',

    opts = {
        keymap = { preset = 'default' },

        appearance = { nerd_font_variant = 'normal' },

        completion = {
            accept = { auto_brackets = { enabled = false } },
            menu = {
                border = 'double',
                draw = {
                    columns = { { 'kind_icon' }, { 'label', 'label_description', gap = 1 }, { 'kind' } },
                    components = {
                        kind_icon = {
                            ellipsis = false,
                            text = function(ctx)
                                local kind_icon, _, _ = require('mini.icons').get('lsp', ctx.kind)
                                return kind_icon
                            end,
                            highlight = function(ctx)
                                local _, hl, _ = require('mini.icons').get('lsp', ctx.kind)
                                return hl
                            end,
                        },
                    },
                },
            },
            documentation = { auto_show = true, auto_show_delay_ms = 500, window = { border = 'double' } },
            -- list = { selection = { preselect = true } },
        },

        sources = {
            default = { 'lsp', 'path', 'snippets', 'buffer', 'lazydev' },
            providers = {
                lazydev = {
                    name = 'LazyDev',
                    module = 'lazydev.integrations.blink',
                    -- make lazydev completions top priority (see `:h blink.cmp`)
                    score_offset = 100,
                },
            },
        },

        -- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
        -- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
        -- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
        --
        -- See the fuzzy documentation for more information
        fuzzy = { implementation = 'prefer_rust_with_warning' },

        -- signature = { enabled = true, { window = { border = 'double' } } },
        signature = { enabled = true },
    },
    opts_extend = { 'sources.default' },
}
