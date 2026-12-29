return {
  "saghen/blink.cmp",
  version = "1.*",
  dependencies = { "rafamadriz/friendly-snippets" },
  opts = {
    snippets = {
      preset = "mini_snippets",
    },
    appearance = { nerd_font_variant = "mono" },
    completion = {
      list = { selection = { preselect = false, auto_insert = false } },
      menu = {
        border = "rounded",
        draw = {
          treesitter = { "lsp" }, -- syntax-colored labels
          columns = { { "kind_icon" }, { "label", "label_description", gap = 1 }, { "kind" } },
        },
      },
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
        window = { border = "rounded" },
      },
      ghost_text = { enabled = true, show_without_selection = true },
    },
    signature = { enabled = true, window = { border = "rounded" } },
    keymap = {
      preset = "super-tab",
      ["<CR>"] = { "accept", "fallback" },
    },
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
      per_filetype = {
        lua = { inherit_defaults = true, "lazydev" },
      },
      providers = {
        lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },
      },
    },
  },
}
