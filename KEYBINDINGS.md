# Keybindings & Commands

Custom keymaps live in `lua/general/keymaps.lua`. Plugin keymaps there apply
only if lazy.nvim has the plugin. Update this file when you change them.

**Leader key:** `<Space>`. Press it and wait to see the available keys (mini.clue).

## General

| Key | Mode | Action |
|-----|------|--------|
| `<leader>w` | n | Window prefix (`<C-w>`) |
| `<leader>id` | n | Insert ISO datetime (`YYYY-MM-DDTHH:MM:SS`) |
| `<leader>tc` | n | Cycle cursor shape (also `:CursorShape mode\|block\|line`) |
| `p` | x | Paste without yanking the selection |
| `<C-a>` | i | Go to first non-blank |
| `<C-e>` | i | Go to end of line (closes the completion menu if it is open) |
| `<C-'>` | i | Jump over a closing bracket or quote |
| `q` | n | Close the quickfix or location list (only inside the list) |

## Terminal

| Key | Mode | Action |
|-----|------|--------|
| `<leader>tt` | n | Toggle the terminal tab (one persistent terminal) |
| `<Esc>` | t | Leave terminal mode |

`:q` hides the terminal and keeps it running. `exit` or `:bd!` ends it.

## Files & Search

| Key | Mode | Action |
|-----|------|--------|
| `<leader>p` | n | Switch project (current tab), then find files |
| `<leader>f` | n | Find files |
| `<leader>/` | n | Search text in the project |
| `<leader>b` | n | Open buffers |
| `<leader>h` | n | Help pages |
| `<leader>e` | n | File explorer (cwd) |
| `<leader>E` | n | File explorer (current file) |

Inside a picker:

| Key | Action |
|-----|--------|
| `<CR>` | Open |
| `<Tab>` | Preview |
| `<C-x>` / `<C-v>` / `<C-t>` | Open in split / vertical split / tab |
| `<C-s>` | Mark item |
| `<Esc>` | Close |

Command-line shortcuts: `:f` (find), `:fs` (split), `:fv` (vertical split),
`:ft` (tab). `:Colo` picks a colorscheme.

## Code (LSP)

| Key | Mode | Action |
|-----|------|--------|
| `gd` | n | Go to definition |
| `K` | n | Hover documentation |
| `<leader>r` | n | References (picker) |
| `<leader>s` | n | Symbols in the current file |
| `<leader>S` | n | Symbols in the project |
| `grr` | n | References (quickfix list) |
| `grn` | n | Rename |
| `gra` | n / x | Code action |
| `gri` | n | Go to implementation |
| `grt` | n | Go to type definition |
| `<C-s>` | i | Signature help |

Go back after a jump with `<C-o>`, and forward with `<C-i>`.

## Diagnostics

A float opens automatically when the cursor rests on a problem.

| Key | Mode | Action |
|-----|------|--------|
| `<leader>d` | n | Open the diagnostic float |
| `<leader>x` | n | List all problems |
| `]d` / `[d` | n | Next / previous diagnostic |

## Formatting (conform)

Files are formatted on save.

| Key / Command | Mode | Action |
|---------------|------|--------|
| `<leader>cf` | n / x | Format buffer or selection |
| `:FormatDisable` | cmd | Stop format-on-save (`!` = current buffer only) |
| `:FormatEnable` | cmd | Resume format-on-save |

## Git

| Key | Mode | Action |
|-----|------|--------|
| `<leader>g` | n | Open Neogit |
| `]h` / `[h` | n | Next / previous hunk |
| `]H` / `[H` | n | Last / first hunk |
| `gh{motion}` | n / x | Stage hunks (`ghgh` = hunk under cursor) |
| `gH{motion}` | n / x | Reset hunks (`gHgh` = hunk under cursor) |

## Completion (blink.cmp)

| Key | Mode | Action |
|-----|------|--------|
| `<Tab>` | i | Accept the first or selected item / next snippet field |
| `<S-Tab>` | i | Previous snippet field |
| `<C-c>` | i | Stop the snippet session |
| `<CR>` | i | Accept the selected item |
| `<C-n>` / `<C-p>` | i | Next / previous item (also `<Down>` / `<Up>`) |
| `<C-Space>` | i | Show menu / toggle documentation |
| `<C-e>` | i | Hide menu |
| `<C-b>` / `<C-f>` | i | Scroll documentation up / down |
| `<C-k>` | i | Toggle signature help |

## Editing

| Key | Mode | Action |
|-----|------|--------|
| `gcc` | n | Toggle comment on the line |
| `gc` | n / x | Toggle comment over a motion or selection |
| `sa{motion}{char}` | n | Add surround (`sa{char}` in visual mode) |
| `sd{char}` | n | Delete surround |
| `sr{old}{new}` | n | Replace surround |
| `sf{char}` / `sF{char}` | n | Find surround right / left |
| `sh{char}` | n | Highlight surround |

## Markdown

`:MarkdownPreviewToggle` opens or closes the browser preview.

## Notes

- **Sessions:** Neovim saves `Session.vim` on exit only at the root of a git
  repo, and loads it when you start `nvim` there without a file.
- **Reload:** Files changed outside Neovim reload on focus, on buffer enter and
  when the cursor rests.
- **Postgres LSP:** Needs a `postgres-language-server.jsonc` in the folder of
  the SQL files or a parent folder.
