return {
  {
    "nvimtools/none-ls.nvim",
    config = function()
      local null_ls = require("null-ls")

      null_ls.setup({
        sources = {
          --Lua
          null_ls.builtins.formatting.stylua,

          --Python
          null_ls.builtins.formatting.black.with({ extra_args = { "--fast" } }),
          null_ls.builtins.diagnostics.ruff,  -- lightweight Python linter

          --Ruby
          null_ls.builtins.formatting.rubocop,
          null_ls.builtins.diagnostics.rubocop,

          --JavaScript / TypeScript / React
          null_ls.builtins.formatting.prettier.with({
            filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "json", "css", "html", "yaml", "markdown" },
          }),
          null_ls.builtins.diagnostics.eslint_d,  -- faster eslint

          --Go
          null_ls.builtins.formatting.gofmt,
          null_ls.builtins.formatting.goimports,
        },
      })

      -- Keymap for formatting
      vim.keymap.set("n", "<leader>cf", function()
        vim.lsp.buf.format({ async = true })
      end, { desc = "Format current buffer" })
    end,
  },
}
