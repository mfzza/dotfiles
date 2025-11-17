return {
    { -- Autoformat
        'stevearc/conform.nvim',
        -- event = { 'BufWritePre' },
        -- i only use formatter on demand
        Lazy = true,
        -- TODO add autocmd to load plugin
        cmd = { 'ConformInfo' },
        keys = {
            {
                '<leader>cf',
                function()
                    require('conform').format { async = true, lsp_format = 'fallback' }
                end,
                mode = { 'n', 'v' },
                desc = '[c]ode [f]ormat buffer',
            },
        },
        opts = {
            notify_on_error = false,
            format_on_save = function(bufnr)
                if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
                    return
                end
                return { timeout_ms = 500, lsp_format = 'fallback' }
            end,

            formatters_by_ft = {
                lua = { 'stylua' },
                html = { 'prettier' },
                css = { 'prettier' },
                scss = { 'prettier' },
                bash = { 'shfmt' },
                -- js = { 'prettierd' },
                -- python = { 'isort', 'black' },
                --
                -- You can use 'stop_after_first' to run the first available formatter from the list
                -- javascript = { "prettierd", "prettier", stop_after_first = true },
            },
        },
        init = function()
            -- If you want the formatexpr, here is the place to set it
            vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
        end,
    },

    vim.api.nvim_create_user_command('FormatDisable', function(args)
        if args.bang then
            -- FormatDisable! will disable formatting just for this buffer
            vim.b.disable_autoformat = true
        else
            vim.g.disable_autoformat = true
        end
    end, {
        desc = 'Disable autoformat-on-save',
        bang = true,
    }),
    vim.api.nvim_create_user_command('FormatEnable', function()
        vim.b.disable_autoformat = false
        vim.g.disable_autoformat = false
    end, {
        desc = 'Enable autoformat-on-save',
    }),

    -- default is disabled
    vim.cmd 'FormatDisable',
}
