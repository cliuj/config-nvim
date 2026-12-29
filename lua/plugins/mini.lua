return {
  {
    "nvim-mini/mini.nvim",
    version = "*",
    config = function()
      local gen_loader = require("mini.snippets").gen_loader
      local tsx = { "javascript/typescript.json", "javascript/react-ts.json" }
      local shell = { "shell/**/*.json" }
      require("mini.snippets").setup({
        snippets = {
          gen_loader.from_runtime("global.json"),
          gen_loader.from_lang({
            lang_patterns = {
              tsx = tsx,
              typescriptreact = tsx,
              bash = shell,
              sh = shell,
              dart = { "dart.json", "frameworks/flutter.json" },
              dockerfile = { "docker/docker_file.json" },
              yaml = { "kubernetes.json", "yaml.json" },
            },
          }),
        },
        -- blink uses <Tab> and <S-Tab> for these actions
        mappings = { expand = "", jump_next = "", jump_prev = "" },
      })

      require("mini.surround").setup()
      require("mini.pairs").setup()
      require("mini.pick").setup({
        mappings = {
          choose_in_split = "<C-x>", -- horizontal split (was <C-s>)
          mark = "<C-s>", -- moved off <C-x>, onto the freed split key
        },
      })
      require("mini.extra").setup()
      require("mini.files").setup()
      require("mini.diff").setup()
      require("mini.git").setup()
      require("mini.statusline").setup()
      require("mini.clue").setup({
        triggers = {
          { mode = { "n", "x" }, keys = "<Leader>" },
          { mode = { "n", "x" }, keys = "g" },
          { mode = "n", keys = "[" },
          { mode = "n", keys = "]" },
        },
      })

      vim.api.nvim_create_user_command("Colo", function()
        MiniExtra.pickers.colorschemes()
      end, {})
      require("mini.sessions").setup({
        autoread = true,
        autowrite = true,
      })

      -- Save to the session that was loaded, or else to the project where
      -- Neovim started. Other projects opened later do not change this.
      local start_dir = vim.fn.getcwd()
      vim.api.nvim_create_autocmd("VimLeavePre", {
        callback = function()
          if vim.v.this_session == "" then
            -- Only create sessions at the root of this git repo
            if not vim.uv.fs_stat(start_dir .. "/.git") then
              return
            end
            vim.v.this_session = start_dir .. "/Session.vim"
          end

          -- Keep the project as the session's cwd, even after :cd
          local session = vim.v.this_session
          local dir = vim.fs.dirname(session)
          if vim.fs.basename(session) == "Session.vim" and vim.fn.getcwd(-1, -1) ~= dir then
            vim.cmd.cd(vim.fn.fnameescape(dir))
          end

          for _, buf in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
            if buf.name ~= "" then
              MiniSessions.write()
              return
            end
          end
        end,
      })
    end,
  },
}
