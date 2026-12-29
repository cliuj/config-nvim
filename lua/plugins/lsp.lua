return {
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = {
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = { "lua_ls" },
      -- typescript-tools.nvim and rustaceanvim start their own servers
      automatic_enable = { exclude = { "ts_ls", "rust_analyzer", "stylua" } },
    },
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = { "saghen/blink.cmp" },
    config = function()
      if vim.fn.executable("clangd") == 1 then
        vim.lsp.enable("clangd")
      end

      if vim.fn.executable("dart") == 1 then
        vim.lsp.enable("dartls")
      end

      if vim.fn.executable("haskell-language-server-wrapper") == 1 then
        vim.lsp.config("hls", { filetypes = { "haskell", "lhaskell", "cabal" } })
        vim.lsp.enable("hls")
      end

      vim.diagnostic.config({
        virtual_text = false,
        virtual_lines = false,
        float = { border = "rounded", source = true },
      })

      vim.api.nvim_create_autocmd("CursorHold", {
        callback = function()
          -- Don't replace an open LSP float, such as hover
          local win = vim.b.lsp_floating_preview
          if win and vim.api.nvim_win_is_valid(win) then
            return
          end
          vim.diagnostic.open_float(nil, { focus = false, scope = "cursor" })
        end,
      })
    end,
  },
}
