local ensure_installed = {
    -- C/Cpp
    'clangd',

    -- bash/sh
    'bash-language-server',
    'shellcheck', -- linter
    'shfmt', -- formatter

    -- lua
    'lua-language-server',

    'stylua', -- formatter

    -- js/ts
    'typescript-language-server',
    'prettier', -- formatter
}

return {
    {
        'folke/lazydev.nvim',
        ft = 'lua',
        cmd = 'LazyDev',
        opts = {
            library = {
                { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
                { path = 'snacks.nvim', words = { 'Snacks' } },
            },
        },
    },

    {
        'williamboman/mason.nvim',
        lazy = false,
        keys = { { '<leader>cm', '<cmd>Mason<cr>', desc = '[c]ode PM ([m]ason)' } },
        build = ':MasonUpdate',
        opts = { ui = { icons = { package_installed = '✓', package_pending = '➜', package_uninstalled = '✗' }, border = 'rounded' } },
    },

    {
        'WhoIsSethDaniel/mason-tool-installer.nvim',
        -- lazy load if ~/.local/share/nvim/mason/ already exists,
        -- but not lazy load if it not exists, so mason will automatically install tools in ensure_installed
        lazy = vim.fn.isdirectory(vim.fn.stdpath 'data' .. '/mason') == 1,
        cmd = { 'MasonToolsInstall', 'MasonToolsUpdate' },
        opts = { ensure_installed = ensure_installed },
        dependencies = { 'williamboman/mason.nvim' },
    },

    {
        'neovim/nvim-lspconfig',
        -- event = { 'BufReadPre', 'BufNewFile' },
        dependencies = {
            -- 'hrsh7th/cmp-nvim-lsp',
            'saghen/blink.cmp',
            'williamboman/mason.nvim',
        },
        config = function()
            require('lspconfig.ui.windows').default_options.border = 'rounded'

            vim.api.nvim_create_autocmd('LspAttach', {
                desc = 'Lsp Actions',
                callback = function(event)
                    local map = function(keys, func, desc, mode)
                        mode = mode or 'n'
                        vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
                    end

                    local client = vim.lsp.get_client_by_id(event.data.client_id)
                    -- special for you, clangd. muachh 💋
                    if client and client.name == 'clangd' then
                        map('<leader>ch', '<cmd>ClangdSwitchSourceHeader<cr>', '[c]ode [s]witch source/header')
                    end
                end,
            })

            local capabilities = require('blink.cmp').get_lsp_capabilities()

            -- Lua
            require('lspconfig').lua_ls.setup {
                capabilities = capabilities,
            }

            -- bashls
            require('lspconfig').bashls.setup {
                capabilities = capabilities,
            }

            -- fish
            require('lspconfig').fish_lsp.setup {
                capabilities = capabilities,
            }

            -- clangd
            require('lspconfig').clangd.setup {
                capabilities = capabilities,
                cmd = {
                    -- '/usr/bin/clangd',
                    'clangd',
                    '--fallback-style=WebKit',
                    '--header-insertion=never',
                    '--query-driver=/home/fuzz/Devs/tools/arm-gnu-toolchain/bin/arm-none-eabi-gcc',
                },
            }

            -- js
            require('lspconfig').ts_ls.setup {
                capabilities = capabilities,
            }
            -- emmet
            require('lspconfig').emmet_ls.setup {
                capabilities = capabilities,
            }
        end,
    },
}
