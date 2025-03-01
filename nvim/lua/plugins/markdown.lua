return {
  "stevearc/conform.nvim", -- Use conform.nvim for formatting
  opts = {
    formatters_by_ft = {
      markdown = { "prettier" }, -- Use Prettier for Markdown
    },
  },
}
