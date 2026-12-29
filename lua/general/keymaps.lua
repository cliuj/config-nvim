local map = vim.api.nvim_set_keymap
local helpers = require("general.helpers")

map("n", "<leader>w", "<C-w>", { noremap = true })

map("t", "<Esc>", "<C-\\><C-n>", { noremap = true })

-- Readline-style line motions in insert mode (override rarely-used defaults)
vim.keymap.set("i", "<C-a>", "<C-o>^", { noremap = true, desc = "Insert: go to first non-blank" })
vim.keymap.set("i", "<C-e>", "<End>", { noremap = true, desc = "Insert: go to end of line" })

-- Jump over a closing pair (bracket/quote) inserted by mini.pairs
vim.keymap.set("i", "<C-'>", function()
  local line = vim.api.nvim_get_current_line()
  local col = vim.api.nvim_win_get_cursor(0)[2]
  local next_char = line:sub(col + 1, col + 1)

  if next_char:match("[%)%]%}\"'`]") then
    return "<Right>"
  end

  return ""
end, { expr = true, desc = "Jump over closing pair" })

vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })

-- Toggle one persistent terminal in its own tab
local term_buf, prev_tab
vim.keymap.set("n", "<leader>tt", function()
  if term_buf and vim.api.nvim_get_current_buf() == term_buf then
    local term_win = vim.api.nvim_get_current_win()
    if prev_tab and vim.api.nvim_tabpage_is_valid(prev_tab) then
      vim.api.nvim_set_current_tabpage(prev_tab)
    end
    vim.api.nvim_win_hide(term_win)
    return
  end

  prev_tab = vim.api.nvim_get_current_tabpage()
  local valid = term_buf and vim.api.nvim_buf_is_valid(term_buf)
  local win = valid and vim.fn.win_findbuf(term_buf)[1]
  if win then
    vim.api.nvim_set_current_win(win) -- already open in another tab
  elseif valid then
    vim.cmd("tab sbuffer " .. term_buf)
  else
    vim.cmd("tabnew | terminal")
    term_buf = vim.api.nvim_get_current_buf()
    vim.bo[term_buf].buflisted = false
  end
  vim.cmd("startinsert")
end, { desc = "Toggle terminal tab" })

-- Plugin keymaps: each group applies only if lazy.nvim has the plugin
if helpers.has("neogit") then
  vim.keymap.set("n", "<leader>g", "<Cmd>Neogit<CR>", { desc = "Neogit" })
end

if helpers.has("conform.nvim") then
  vim.keymap.set({ "n", "x" }, "<leader>cf", function()
    require("conform").format({ async = true })
  end, { desc = "Format buffer/selection" })
end

if helpers.has("snacks.nvim") then
  vim.keymap.set("n", "<leader>p", function()
    Snacks.picker.projects()
  end, { desc = "Switch project" })
end

if helpers.has("mini.nvim") then
  -- mini.pick
  vim.keymap.set("n", "<leader>f", "<Cmd>Pick files<CR>", { desc = "Pick files" })
  vim.keymap.set("n", "<leader>/", "<Cmd>Pick grep_live<CR>", { desc = "Pick grep_live" })
  vim.keymap.set("n", "<leader>b", "<Cmd>Pick buffers<CR>", { desc = "Pick buffers" })
  vim.keymap.set("n", "<leader>h", "<Cmd>Pick help<CR>", { desc = "Pick help" })
  vim.keymap.set("n", "<leader>x", "<Cmd>Pick diagnostic<CR>", { desc = "Project problems" })

  -- mini.extra LSP pickers
  -- Call Lua directly: `:Pick lsp scope=...` raises E79 when 'shell' is fish
  vim.keymap.set("n", "<leader>s", function()
    MiniExtra.pickers.lsp({ scope = "document_symbol" })
  end, { desc = "File symbols" })
  vim.keymap.set("n", "<leader>S", function()
    MiniExtra.pickers.lsp({ scope = "workspace_symbol_live" })
  end, { desc = "Project symbols" })
  vim.keymap.set("n", "<leader>r", function()
    MiniExtra.pickers.lsp({ scope = "references" })
  end, { desc = "References" })

  -- mini.files
  vim.keymap.set("n", "<leader>e", function()
    MiniFiles.open()
  end, { desc = "MiniFiles (cwd)" })
  vim.keymap.set("n", "<leader>E", function()
    MiniFiles.open(vim.api.nvim_buf_get_name(0))
  end, { desc = "MiniFiles (current file)" })
end

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { noremap = true, desc = "Diagnostic float" })

vim.keymap.set("x", "p", '"_dP', { noremap = true, desc = "Paste without yanking selection" })

vim.keymap.set("n", "<leader>id", function()
  vim.api.nvim_put({ vim.fn.strftime("%Y-%m-%dT%H:%M:%S") }, "c", true, true)
end, { noremap = true, desc = "Insert ISO datetime" })

-- Cursor shape presets, toggled at runtime
do
  local term = "t:block-blinkon500-blinkoff500-TermCursor"

  -- Ordered list of named presets; <leader>tc cycles through them.
  local presets = {
    -- Mode-aware: block in normal/visual, vertical bar in insert (matches settings.lua)
    { name = "mode", value = "n-v-c-sm:block-Cursor,i-ci-ve:ver25-Cursor,r-cr-o:hor20-Cursor," .. term },
    { name = "block", value = "a:block-Cursor," .. term },
    { name = "line", value = "a:ver25-Cursor," .. term },
  }

  local idx = 1

  local function apply(i)
    idx = i
    vim.opt.guicursor = presets[idx].value
    vim.notify("cursor: " .. presets[idx].name)
  end

  -- :CursorShape mode|block|line  (no arg = cycle to next preset)
  vim.api.nvim_create_user_command("CursorShape", function(o)
    if o.args == "" then
      apply(idx % #presets + 1)
    else
      for i, p in ipairs(presets) do
        if p.name == o.args then
          return apply(i)
        end
      end
      vim.notify("unknown cursor preset: " .. o.args, vim.log.levels.ERROR)
    end
  end, {
    nargs = "?",
    complete = function()
      return { "mode", "block", "line" }
    end,
  })

  vim.keymap.set("n", "<leader>tc", function()
    apply(idx % #presets + 1)
  end, { noremap = true, desc = "Cycle cursor shape" })
end

helpers.cabbrev("f", "find")
helpers.cabbrev("fs", "sfind")
helpers.cabbrev("fv", "vert sfind")
helpers.cabbrev("ft", "tabfind")
