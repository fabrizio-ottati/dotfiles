vim.filetype.add {
  extension = {
    fab = "fablang",
    imp = "lisp",
    mlir = "mlir",
    ron = "ron",
    td = "tablegen",
    cl = "cpp",
    spvasm = "asm",
  },
}

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local opts = { buffer = ev.buf }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
  end,
})
