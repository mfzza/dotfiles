return {
    {
        'folke/lazydev.nvim',
        ft = 'lua',
        -- cmd = 'LazyDev',
        opts = {
            library = {
                { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
                { path = 'snacks.nvim', words = { 'Snacks' } },
            },
        },
    },
    {
        -- Main LSP Configuration
        'neovim/nvim-lspconfig',
        dependencies = {
            -- { 'mason-org/mason.nvim', opts = {} },
            -- 'mason-org/mason-lspconfig.nvim',
            -- 'WhoIsSethDaniel/mason-tool-installer.nvim',
            'saghen/blink.cmp',
        },
        config = function()
            vim.api.nvim_create_autocmd('LspAttach', {
                group = vim.api.nvim_create_augroup('config-lsp-attach', { clear = true }),
                callback = function(event)
                    local map = function(keys, func, desc, mode)
                        mode = mode or 'n'
                        vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
                    end

                    map('grn', vim.lsp.buf.rename, '[R]e[n]ame')
                    map('gra', vim.lsp.buf.code_action, '[G]oto Code [A]ction', { 'n', 'x' })
                    local client = vim.lsp.get_client_by_id(event.data.client_id)
                    if client and client.name == 'clangd' then
                        map('<leader>ch', '<cmd>ClangdSwitchSourceHeader<cr>', '[c]ode [s]witch source/header')
                    end
                end,
            })

            -- Diagnostic Config
            -- See :help vim.diagnostic.Opts
            vim.diagnostic.config {
                severity_sort = true,
                float = { border = 'rounded', source = 'if_many' },
                underline = { severity = vim.diagnostic.severity.ERROR },
                signs = {
                    text = {
                        [vim.diagnostic.severity.ERROR] = '󰅚 ',
                        [vim.diagnostic.severity.WARN] = '󰀪 ',
                        [vim.diagnostic.severity.INFO] = '󰋽 ',
                        [vim.diagnostic.severity.HINT] = '󰌶 ',
                    },
                },
                virtual_text = {
                    source = 'if_many',
                    spacing = 2,
                    format = function(diagnostic)
                        local diagnostic_message = {
                            [vim.diagnostic.severity.ERROR] = diagnostic.message,
                            [vim.diagnostic.severity.WARN] = diagnostic.message,
                            [vim.diagnostic.severity.INFO] = diagnostic.message,
                            [vim.diagnostic.severity.HINT] = diagnostic.message,
                        }
                        return diagnostic_message[diagnostic.severity]
                    end,
                },
            }

            local capabilities = require('blink.cmp').get_lsp_capabilities()

            -- Lua
            vim.lsp.config('lua_ls', {
                capabilities = capabilities,
                settings = {
                    Lua = {
                        completion = {
                            callSnippet = 'Replace',
                        },
                        -- You can toggle below to ignore Lua_LS's noisy `missing-fields` warnings
                        -- diagnostics = { disable = { 'missing-fields' } },
                    },
                },
            })

            -- bashls
            vim.lsp.config('bashls', {
                capabilities = capabilities,
            })

            -- fish
            vim.lsp.config('fish_lsp', {
                capabilities = capabilities,
            })

            -- go
            vim.lsp.enable('gopls', { capabilities = capabilities })

            -- clangd
            vim.lsp.config('clangd', {
                on_attach = on_attach,
                capabilities = capabilities,
                filetypes = { 'c', 'cpp', 'cc', 'cxx' },
                cmd = {
                    'clangd-19',
                    '--header-insertion=never',
                    '--header-insertion-decorators=false',
                    '--clang-tidy=true',
                    '--background-index=true',
                    '--pch-storage=memory',
                    '--completion-style=detailed',
                    '--j=4',
                    '--fallback-style=Google',
                },
            })
            vim.lsp.enable 'clangd'
            -- -- js
            -- require('lspconfig').ts_ls.setup {
            --     capabilities = capabilities,
            -- }
            -- -- emmet
            -- require('lspconfig').emmet_ls.setup {
            --     capabilities = capabilities,
            -- }
        end,
    },
}
