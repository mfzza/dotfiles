return {
    require('mini.hipatterns').setup { -- [[[
        highlighters = {
            hex_color = require('mini.hipatterns').gen_highlighter.hex_color(),
            -- https://github.com/echasnovski/mini.nvim/discussions/783
            -- Highlight standalone 'FIXME', 'HACK', 'TODO', 'NOTE'
            fixme = { pattern = '%f[%w]()FIXME()%f[%W]', group = 'MiniHipatternsFixme' },
            hack = { pattern = '%f[%w]()HACK()%f[%W]', group = 'MiniHipatternsHack' },
            todo = { pattern = '%f[%w]()TODO()%f[%W]', group = 'MiniHipatternsTodo' },
            note = { pattern = '%f[%w]()NOTE()%f[%W]', group = 'MiniHipatternsNote' },
            debug = { pattern = '%f[%w]()DEBUG()%f[%W]', group = 'MiniHipatternsFixme' },
        },
    }, -- ]]]
}
