local group = vim.api.nvim_create_augroup("willian_empty_start", { clear = true })

vim.api.nvim_create_autocmd("VimEnter", {
  group = group,
  callback = function()
    if vim.fn.argc() ~= 0 or vim.api.nvim_buf_get_name(0) ~= "" then
      return
    end

    vim.schedule(function()
      require("neo-tree.command").execute({
        action = "show",
        source = "filesystem",
        position = "left",
        dir = vim.uv.cwd(),
      })
    end)
  end,
})
