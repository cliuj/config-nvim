return {
  {
    "folke/snacks.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      picker = {
        ui_select = false, -- keep the current vim.ui.select
        sources = {
          projects = {
            dev = { "~/Develop" },
            patterns = { ".git" },
            max_depth = 3, -- also find repos like ~/Develop/group/repo
            -- The default action, load_session, changes the cwd before
            -- mini.sessions saves the old project, so the saved cwd is wrong
            confirm = { "tcd", "picker_files" },
          },
        },
      },
    },
  },
}
