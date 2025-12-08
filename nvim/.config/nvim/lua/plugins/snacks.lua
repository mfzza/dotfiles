---@diagnostic disable: missing-fields
return {
    'folke/snacks.nvim',
    -- enabled = false,
    priority = 1000,
    lazy = false,
    opts = {
        bigfile = { enabled = true },
        quickfile = { enabled = true },
        indent = { -- [[[
            enabled = false, -- disable first
            indent = {},
            animate = { enabled = false },
            scope = { char = '▎', underline = true, only_current = true },
            chunk = { enabled = true },
            blank = {},
        }, -- ]]]
        input = { enabled = true },
        notifier = { enabled = true },
        picker = { enabled = true, layouts = { default = { layout = { width = 0.95, height = 0.95 } } } },
    },

    -- stylua: ignore
     keys = {
        -- scratch
        { "<M-s>", function() Snacks.scratch() end, desc = "toggle scratch buffer" },
        { "<M-S-s>",  function() Snacks.scratch.select() end, desc = "[s]elect [S]cratch Buffer" },

        -- notification
        -- { "<leader>n", function() Snacks.notifier.show_history() end, desc = "[n]otification" },
        { "<leader>n", function() Snacks.picker.notifications() end, desc = "[n]otification" },
        { "<leader>N", function() Snacks.notifier.hide() end, desc = "BEGONE!! [N]OTIFICATION" },

        -- terminal
        { "<c-/>", function() Snacks.terminal() end, desc = "Terminal" },
        { "<c-/>", '<cmd>close<cr>', mode = "t" },
        { "<c-\\>", function() Snacks.terminal('/usr/bin/fish') end, desc = "Float Terminal" },
        { "<c-\\>", '<cmd>close<cr>', mode = "t" },

        { "<leader>fR", function() Snacks.rename.rename_file() end, desc = "snacks: [f]ile [R]ename" },
        { "<leader>fe", function () Snacks.explorer() end, desc = "snacks: [f]ile [e]xplorer" },
        { "<leader>s\\", function () Snacks.picker.keymaps({
            layout = "vscode",
            pattern = "Toggle ",
            title = "Toggleable",
            format = function (item)
                local ret = {}
                local k = item.item
                ret[#ret + 1] = { k.desc .. " (" .. k.lhs .. ")" }
                return ret
            end
        }) end, desc = "[s]earch [\\]oggleable" },

        { "<leader>gt", function () Snacks.picker.pickers({layout = "select", pattern = "git_"}) end, desc = "snacks: [g]it [t]oolbox" },
        { "<leader>gb", function() Snacks.gitbrowse() end, desc = "[g]it [b]rowse", mode = { "n", "v" } },
        { "<leader>gB", function() Snacks.git.blame_line() end, desc = "[g]it [B]lame Line" },
        { '<leader>gzs', function() Snacks.lazygit() end, desc = '[g]it la[z]ygit [s]tatus' },
        { "<leader>gzf", function() Snacks.lazygit.log_file() end, desc = "[g]it La[z]ygit [l]og file" },
        { "<leader>gzL", function() Snacks.lazygit.log() end, desc = "[g]it La[z]ygit [L]og (cwd)" },

        { "<leader>/", function() Snacks.picker.grep_buffers() end, desc = "search" },

        -- picker find or file [[[
        { "<leader>fs", function() Snacks.picker.smart() end, desc = "[f]ind file [s]mart" },
        { "<leader>f<space>", function() Snacks.picker.buffers() end, desc = "[f]ind [b]uffers" },
        { "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "[f]ind [c]onfig file" },
        { "<leader>ff", function() Snacks.picker.files() end, desc = "[f]ind [f]iles" },
        { "<leader>fg", function() Snacks.picker.git_files() end, desc = "[f]ind [g]it files" },
        { "<leader>fp", function() Snacks.picker.projects() end, desc = "[f]ind [p]rojects" },
        { "<leader>fr", function() Snacks.picker.recent() end, desc = "[f]ind [r]ecent files" },
        -- picker find file ]]]
        -- picker search [[[
        { "<leader>s:", function() Snacks.picker.command_history() end, desc = "[s]earch [:]command history" },
        { "<leader>sb", function() Snacks.picker.lines() end, desc = "[s]earch [b]uffer lines" },
        { "<leader>sg", function() Snacks.picker.grep() end, desc = "[s]earch [g]rep" },
        { "<leader>sw", function() Snacks.picker.grep_word() end, desc = "[s]earch [w]ord", mode = { "n", "x" } },
        { '<leader>s"', function() Snacks.picker.registers() end, desc = "[s]earch [\"]registers" },
        { '<leader>s/', function() Snacks.picker.search_history() end, desc = "[s]earch [/]search history" },
        { "<leader>sD", function() Snacks.picker.diagnostics() end, desc = "[s]earch [D]iagnostics" },
        { "<leader>sd", function() Snacks.picker.diagnostics_buffer() end, desc = "[s]earch buffer [d]iagnostics" },
        { "<leader>s.", function() Snacks.picker.resume() end, desc = "[s]earch [.]repeat" },
        { "<leader>su", function() Snacks.picker.undo() end, desc = "[s]earch [u]ndo history" },
        { "<leader>sh", function() Snacks.picker.help() end, desc = "[s]earch [h]elp Pages" },
        { "<leader>sk", function() Snacks.picker.keymaps() end, desc = "[s]earch n[v]im [k]eymaps" },

        -- nvim builtin
        { '<leader>sv"', function() Snacks.picker.registers() end, desc = "[s]earch n[v]im [\"]registers" },
        { "<leader>sva", function() Snacks.picker.autocmds() end, desc = "[s]earch n[v]im [a]utocmds" },
        { "<leader>svc", function() Snacks.picker.commands() end, desc = "[s]earch n[v]im [c]ommands" },
        { "<leader>svh", function() Snacks.picker.help() end, desc = "[s]earch n[v]im [h]elp Pages" },
        { "<leader>svH", function() Snacks.picker.highlights() end, desc = "[s]earch n[v]im [H]ighlights" },
        { "<leader>svi", function() Snacks.picker.icons() end, desc = "[s]earch n[v]im [i]cons" },
        { "<leader>svj", function() Snacks.picker.jumps() end, desc = "[s]earch n[v]im [j]umps" },
        { "<leader>svk", function() Snacks.picker.keymaps() end, desc = "[s]earch n[v]im [k]eymaps" },
        { "<leader>svl", function() Snacks.picker.loclist() end, desc = "[s]earch n[v]im [l]ocation list" },
        { "<leader>svm", function() Snacks.picker.marks() end, desc = "[s]earch n[v]im [m]arks" },
        { "<leader>svM", function() Snacks.picker.man() end, desc = "[s]earch n[v]im [M]an Pages" },
        { "<leader>svp", function() Snacks.picker.lazy() end, desc = "[s]earch Search for n[v]im [p]lugin Spec" },
        { "<leader>svq", function() Snacks.picker.qflist() end, desc = "[s]earch n[v]im [q]uickfix list" },
        { "<leader>svt", function() Snacks.picker.colorschemes() end, desc = "[s]earch n[v]im [t]heme/colorschemes" },
        -- search ]]]
        -- picker LSP [[[
        { "gd", function() Snacks.picker.lsp_definitions() end, desc = "LSP: Goto Definition" },
        { "gD", function() Snacks.picker.lsp_declarations() end, desc = "LSP: Goto Declaration" },
        { "grr", function() Snacks.picker.lsp_references() end, nowait = true, desc = "LSP: Goto References" },
        { "gri", function() Snacks.picker.lsp_implementations() end, desc = "LSP: Goto Implementation" },
        { "grt", function() Snacks.picker.lsp_type_definitions() end, desc = "LSP: Goto T[y]pe Definition" },
        { "grs", function() Snacks.picker.lsp_symbols() end, desc = "LSP: [s]earch s[y]mbols" },
        { "grS", function() Snacks.picker.lsp_workspace_symbols() end, desc = "LSP: [s]earch Workspace s[Y]mbols" },
    },
    -- picker LSP ]]]

    init = function()
        -- lsp progress [[[
        vim.api.nvim_create_autocmd('LspProgress', {
            callback = function(ev)
                local spinner = { '⠋', '⠙', '⠹', '⠸', '⠼', '⠴', '⠦', '⠧', '⠇', '⠏' }
                vim.notify(vim.lsp.status(), 'info', {
                    id = 'lsp_progress',
                    title = 'LSP Progress',
                    opts = function(notif)
                        notif.icon = ev.data.params.value.kind == 'end' and ' ' or spinner[math.floor(vim.uv.hrtime() / (1e6 * 80)) % #spinner + 1]
                    end,
                })
            end,
        })
        -- lsp progress ]]]

        -- toggle [[[
        -- stylua: ignore
        vim.api.nvim_create_autocmd('User', {
            pattern = 'VeryLazy',
            callback = function()
                -- Create some toggle mappings
                Snacks.toggle.option('spell', { name = 'Spelling' }):map '\\S'
                Snacks.toggle.option('wrap', { name = 'Wrap' }):map '\\w'
                Snacks.toggle.option('relativenumber', { name = 'Relative Number' }):map '\\L'
                Snacks.toggle.diagnostics():map '\\d'
                Snacks.toggle.line_number():map '\\l'

                Snacks.toggle.treesitter():map '\\T'
                Snacks.toggle.option('background', { off = 'light', on = 'dark', name = 'Dark Background' }):map '\\b'
                Snacks.toggle.inlay_hints():map '\\h'

                Snacks.toggle.zen():map '\\z'
                Snacks.toggle.zoom():map '\\Z'
                Snacks.toggle.indent():map '\\i'
                Snacks.toggle.dim():map '\\D'
                Snacks.toggle.scroll():map '\\x'

                -- CUSTOM TRGGLER
                Snacks.toggle.new({
                    name = 'Diagnostics Message',
                    ---@diagnostic disable-next-line: return-type-mismatch
                    get = function() return vim.diagnostic.config().virtual_text end,
                    set = function(state) vim.diagnostic.config { virtual_text = state } end,
                }, {}):map '\\m'

                Snacks.toggle.new({
                    name = 'Pairs',
                    get = function() return not vim.g.minipairs_disable end,
                    set = function() vim.g.minipairs_disable = not vim.g.minipairs_disable end,
                }, {}):map '\\p'
                Snacks.toggle.new({
                    name = 'Word Highlight',
                    get = function() return not vim.g.minicursorword_disable end,
                    set = function() vim.g.minicursorword_disable = not vim.g.minicursorword_disable end,
                }, {}):map '\\H'

                Snacks.toggle.new({
                    name = 'TSContext',
                    get = function() return require('treesitter-context').enabled() end,
                    set = function() vim.cmd("TSContext toggle") end,
                }, {}):map '\\c'
                Snacks.toggle.new({
                    name = 'autoformat',
                    get = function() return not vim.g.disable_autoformat end,
                    set = function() if vim.g.disable_autoformat then vim.cmd("FormatEnable") else vim.cmd("FormatDisable") end end,
                }, {}):map '\\f'
                Snacks.toggle.new({
                    name = 'centered',
                    get = function() return vim.opt.scrolloff:get() ~= 0 end,
                    set = function ()
                        local enable = vim.opt.scrolloff:get() == 0
                        vim.opt.scrolloff = enable and 999 or 0
                    end
                }, {}):map '\\s'

                Snacks.toggle.new({
                    name = 'transparent',
                    get = function() return vim.g.transparent_background end,
                    set = function() vim.cmd("ToggleTransparent") end,
                }, {}):map '\\t'

            end,
        })
        -- toggle ]]]
    end,
}

-- vim: foldmethod=marker foldlevel=0 foldmarker=[[[,]]]
