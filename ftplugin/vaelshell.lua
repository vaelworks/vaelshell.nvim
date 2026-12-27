-- VaelShell ftplugin for Neovim.
-- Sets // comments and 2-space indentation, and starts the `vsh lsp`
-- language server via the built-in LSP client.

vim.bo.commentstring = "// %s"
vim.bo.shiftwidth = 2
vim.bo.tabstop = 2
vim.bo.softtabstop = 2
vim.bo.expandtab = true

local bufnr = vim.api.nvim_get_current_buf()
local root_dir = nil
if vim.fs and vim.fs.root then
  root_dir = vim.fs.root(bufnr, { "module.vshm", ".git" })
end
root_dir = root_dir or vim.fn.getcwd()

if vim.lsp and vim.lsp.start then
  vim.lsp.start({
    name = "vaelshell-lsp",
    cmd = { "vsh", "lsp" },
    root_dir = root_dir,
  }, { reuse_client = function(client, config)
    return client.config.root_dir == config.root_dir
  end })
end
