vim.pack.add({ 'https://codeberg.org/ziglang/zig.vim' })

vim.g.zig_fmt_parse_errors = 0
vim.g.zig_fmt_autosave = 0

vim.lsp.config['zls'] = {
  cmd = { 'zls' },
  filetypes = { 'zig', 'zon' },
  root_markers = { 'build.zig', '.git' },
  settings = {
    zls = {
      -- enable_build_on_save = true,
    },
  },
}
vim.lsp.enable('zls')

vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = { '*.zig', '*.zon' },
  callback = function(ev)
    vim.lsp.buf.format({ bufnr = ev.buf })
  end,
})
