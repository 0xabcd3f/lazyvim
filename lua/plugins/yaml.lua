return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "yamlfmt",
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        yamlls = {
          capabilities = {
            textDocument = {
              completion = {
                completionItem = {
                  snippetSupport = false,
                },
              },
            },
          },
          settings = {
            yaml = {
              format = {
                enable = false,
              },
            },
          },
        },
      },
    },
  },

  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.yaml = { "yamlfmt" }
      opts.formatters = opts.formatters or {}
      opts.formatters.yamlfmt = {
        prepend_args = {
          "-formatter",
          table.concat({
            "type=basic",
            "indent=2",
            "indentless_arrays=true",
            "retain_line_breaks_single=true",
            "trim_trailing_whitespace=true",
            "pad_line_comments=1",
          }, ","),
        },
      }
      return opts
    end,
  },
}
