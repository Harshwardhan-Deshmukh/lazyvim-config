return {
  -- Ensure Mason installs the bicep-lsp
  {
    "mason-org/mason-lspconfig.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      table.insert(opts.ensure_installed, "bicep")
    end,
  },
  -- Configure LSP for Bicep files
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bicep = {
          -- You can add custom settings for bicep-lsp here if needed
        },
      },
      setup = {
        bicep = function(_, opts)
          -- Optionally add special setup if required; usually not needed
          return false
        end,
      },
    },
  },
}
