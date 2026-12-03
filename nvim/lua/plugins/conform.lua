return {
  "stevearc/conform.nvim",
  opts = {},
  config = function()
    local prettier = { "prettierd", "prettier" }
    require("conform").setup({
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "isort", "black" },
        rust = { "rustfmt" },
        javascript = prettier,
        javascriptreact = prettier,
        typescript = prettier,
        typescriptreact = prettier,
        vue = prettier,
        php = { "pint" },
        blade = { "pint" },
      },
      formatters = {
        stylua = {
          prepend_args = { "--indent-type", "Spaces", "--indent-width", "4" },
        },
        isort = {
          prepend_args = { "--profile", "black" },
        },
        prettier = {
          prepend_args = {
            "--tab-width",
            "4",
            "--bracket-same-line",
            "true",
            "--print-width",
            "100",
          },
        },
      },
    })
    vim.api.nvim_create_autocmd("BufWritePre", {
      pattern = "*",
      callback = function(args)
        require("conform").format({ bufnr = args.buf })
      end,
    })
  end,
}
