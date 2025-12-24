return {
  {
    "nvimtools/none-ls-extras.nvim",
  },
  {
    "nvimtools/none-ls.nvim",
    config = function()
      local augroup = vim.api.nvim_create_augroup("LspFormatting", {})
      local null_ls = require("null-ls")

      -- Import Ruff from none-ls-extras
      local ruff = require("none-ls.diagnostics.ruff")

      local on_attach = function(client, bufnr)
        if client.supports_method("textDocument/formatting") then
          vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })
          vim.api.nvim_create_autocmd("BufWritePre", {
            group = augroup,
            buffer = bufnr,
            callback = function()
              vim.lsp.buf.format({ bufnr = bufnr })
            end,
          })
        end
      end

      null_ls.setup({
        sources = {
          null_ls.builtins.formatting.stylua,
          null_ls.builtins.completion.spell,
          null_ls.builtins.diagnostics.mypy,
          ruff, -- use the correct one
          null_ls.builtins.formatting.black,
          require("none-ls.diagnostics.eslint"),
        },
        on_attach = on_attach,
      })

      -- Optional manual formatting keybind
      vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
    end,
  },
}
