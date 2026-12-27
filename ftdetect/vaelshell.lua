-- VaelShell filetype detection for Neovim.
-- Maps *.vsh / *.vshm, and files whose shebang names vsh
-- (e.g. #!/usr/bin/env vsh), to the `vaelshell` filetype.

vim.filetype.add({
  extension = {
    vsh = "vaelshell",
    vshm = "vaelshell",
  },
})

vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
  group = vim.api.nvim_create_augroup("VaelShellFtdetect", { clear = true }),
  pattern = "*",
  callback = function(args)
    local first_line = vim.fn.getline(1)
    if first_line:match("^#!.*[%s/]vsh(%s|$)") then
      vim.bo[args.buf].filetype = "vaelshell"
    end
  end,
})
