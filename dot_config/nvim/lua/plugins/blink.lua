vim.pack.add({
    {
        src = "https://github.com/saghen/blink.cmp",
        version = vim.version.range("1.*"),
    },
})

require("blink.cmp").setup({
    enabled = function()
        return vim.bo.buftype ~= "prompt"
            and vim.b.completion ~= false
            and #vim.lsp.get_clients({ bufnr = 0 }) > 0
    end,
    -- <C-space> open, <C-n>/<C-p> or <Up>/<Down> navigate,
    -- Tab to accept, <C-e> dismiss
    keymap = { preset = "super-tab" },
    completion = {
        -- Nothing is inserted until you choose an item
        list = { selection = { preselect = false, auto_insert = false } },
        documentation = { auto_show = true, auto_show_delay_ms = 200 },
    },
    sources = {
        default = { "lsp", "path", "snippets", "buffer" },
    },
    fuzzy = { implementation = "prefer_rust_with_warning" },
})

vim.lsp.config("*", {
    capabilities = require("blink.cmp").get_lsp_capabilities(),
})
