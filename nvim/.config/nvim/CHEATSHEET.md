# NvChad Cheatsheet (for VS Code users)

Taken from your installed config: NvChad v2.5 on Neovim 0.12.

## How to read this

| Notation | Means |
|---|---|
| `<leader>` | **Space** (set in `init.lua`) |
| `<C-x>` | Ctrl + x |
| `<A-x>` | Alt/Option + x (on macOS your terminal must send Option as Meta) |
| `<S-x>` | Shift + x |
| `<CR>` | Enter |
| **n / i / v / t** | Normal / Insert / Visual / Terminal mode |

> **Lost?** Press `Space` and wait: **which-key** pops up and lists every key you can press next.
> `Space ch` opens NvChad's built-in searchable cheatsheet. `Space wK` lists every keymap.

---

## 1. Modes: the big mindset shift

VS Code is always "typing mode". Vim has modes:

| Key | From → To | What it does |
|---|---|---|
| `i` | Normal → Insert | Insert text before the cursor |
| `a` | Normal → Insert | Insert text after the cursor |
| `I` / `A` | Normal → Insert | Insert at start / end of the line |
| `o` / `O` | Normal → Insert | Open a new line below / above and start typing |
| `Esc` or `jk` | Insert → Normal | Back to Normal mode (`jk` is your custom mapping) |
| `v` | Normal → Visual | Select characters |
| `V` | Normal → Visual | Select whole lines |
| `<C-v>` | Normal → Visual | Select a block/column (like VS Code's Alt+Shift drag) |
| `;` or `:` | Normal → Command | Run a command like `:w` (`;` is your custom shortcut) |

**Rule of thumb:** live in Normal mode. Enter Insert only to type, then leave right away.

---

## 2. Files, saving and quitting

| Key / Command | VS Code equivalent | What it does |
|---|---|---|
| `<C-s>` (n) | Ctrl+S | Save the file |
| `:w` | Ctrl+S | Save |
| `:q` | Close editor | Close the window (fails if there are unsaved changes) |
| `:q!` | Don't save | Close and throw away changes |
| `:wq` or `:x` | Save & close | Save and close |
| `:qa` | Quit app | Quit Neovim entirely |
| `<C-c>` (n) | Ctrl+A, Ctrl+C | Copy the **whole file** to the system clipboard (not "copy line") |

---

## 3. File explorer (nvim-tree): the sidebar

| Key | VS Code equivalent | What it does |
|---|---|---|
| `<C-n>` | Ctrl+B | Show/hide the file tree |
| `Space e` | Ctrl+Shift+E | Jump the cursor into the file tree |

**Inside the tree:**

| Key | What it does |
|---|---|
| `Enter` / `o` | Open the file or expand the folder |
| `<C-v>` | Open the file in a vertical split (side by side) |
| `<C-x>` | Open the file in a horizontal split |
| `<C-t>` | Open the file in a new tab |
| `a` | Create a new file (end the name with `/` to make a folder) |
| `r` | Rename |
| `d` | Delete |
| `x` / `c` / `p` | Cut / copy / paste a file |
| `y` | Copy the file name |
| `Y` | Copy the relative path |
| `H` | Show/hide dotfiles |
| `I` | Show/hide git-ignored files |
| `R` | Refresh the tree |
| `-` | Go up one directory |
| `g?` | Show all tree shortcuts |

---

## 4. Finding things (Telescope)

| Key | VS Code equivalent | What it does |
|---|---|---|
| `Space ff` | Ctrl+P | Find a file by name |
| `Space fa` | — | Find **all** files, including hidden and git-ignored ones |
| `Space fw` | Ctrl+Shift+F | Search text across the whole project (live grep) |
| `Space fz` | Ctrl+F | Fuzzy-search inside the current file |
| `Space fb` | Ctrl+Tab | List open buffers (files) |
| `Space fo` | Open Recent | Recently opened files |
| `Space fh` | Help | Search Neovim's help pages |
| `Space ma` | — | List your bookmarks (marks) |
| `Space cm` | Git timeline | Browse git commits |
| `Space gt` | Source Control | See changed files (git status) |
| `Space pt` | — | Pick one of your hidden terminals |
| `Space th` | Color Theme | Theme picker with live preview |

**Inside Telescope:** type to filter. `<C-n>`/`<C-p>` or arrow keys move up/down, `Enter` opens, `<C-v>` opens in a vertical split, `<C-x>` in a horizontal split. `Esc` switches to Normal mode, then `q` closes.

> `Space fw` needs `ripgrep`: `brew install ripgrep`.

---

## 5. Buffers (open files / "tabs" at the top)

NvChad's top bar ("tabufline") shows open files, much like VS Code tabs.

| Key | VS Code equivalent | What it does |
|---|---|---|
| `Tab` (n) | Ctrl+PageDown | Next open file |
| `Shift+Tab` (n) | Ctrl+PageUp | Previous open file |
| `Space x` | Ctrl+W | Close the current file |
| `Space b` | Ctrl+N | New empty file |

---

## 6. Windows / splits

| Key | VS Code equivalent | What it does |
|---|---|---|
| `:vsp` | Ctrl+\ | Split the screen vertically |
| `:sp` | — | Split the screen horizontally |
| `<C-h>` / `<C-l>` | Ctrl+1/2… | Move to the split on the left / right |
| `<C-j>` / `<C-k>` | — | Move to the split below / above |
| `<C-w>q` | Close group | Close the current split |
| `<C-w>=` | — | Make all splits the same size |
| `<C-w>o` | — | Close all other splits |

---

## 7. Terminal

| Key | VS Code equivalent | What it does |
|---|---|---|
| `<A-i>` | — | Toggle a **floating** terminal (very handy) |
| `<A-h>` | Ctrl+` | Toggle a terminal at the bottom |
| `<A-v>` | — | Toggle a terminal on the right side |
| `Space h` | New Terminal | Open a new terminal at the bottom |
| `Space v` | Split Terminal | Open a new terminal on the right |
| `<C-x>` (t) | — | Leave terminal typing mode, so you can scroll or copy |

---

## 8. Code intelligence (LSP)

Works in files whose language server is enabled: Lua, TS/JS, ESLint, Python, C/C++, HTML, CSS.

| Key | VS Code equivalent | What it does |
|---|---|---|
| `K` | Hover | Show docs/type for the symbol under the cursor |
| `gd` | F12 | Go to definition |
| `gD` | — | Go to declaration |
| `grr` | Shift+F12 | Find all references |
| `gri` | Ctrl+F12 | Go to implementation |
| `Space D` | — | Go to type definition |
| `Space ra` | F2 | Rename the symbol everywhere (NvChad renamer) |
| `grn` | F2 | Rename (built-in Neovim version) |
| `gra` | Ctrl+. | Code actions / quick fix |
| `gO` | Ctrl+Shift+O | List symbols in the file |
| `<C-s>` (i) | Ctrl+Shift+Space | Show function signature help while typing |
| `<C-o>` | Alt+← | Jump back (after `gd` etc.) |
| `<C-i>` | Alt+→ | Jump forward |
| `Space fm` | Shift+Alt+F | Format the file (conform.nvim, falls back to the LSP) |

**Diagnostics (errors/warnings):**

| Key | VS Code equivalent | What it does |
|---|---|---|
| `]d` / `[d` | F8 / Shift+F8 | Next / previous problem |
| `<C-w>d` | Hover on error | Show the full error message under the cursor |
| `Space ds` | Ctrl+Shift+M | List all problems in the file |

**Workspace folders:** `Space wa` add, `Space wr` remove, `Space wl` list.

**Install more language servers/formatters:** `:Mason` (`i` installs, `X` uninstalls, `g?` shows help). Then add the server name to `lua/configs/lspconfig.lua`.

---

## 9. Autocomplete (nvim-cmp), in Insert mode

| Key | What it does |
|---|---|
| `Tab` / `Shift+Tab` | Next / previous suggestion (also jumps through snippet fields) |
| `<C-n>` / `<C-p>` | Next / previous suggestion |
| `Enter` | Accept the suggestion |
| `<C-Space>` | Open suggestions manually |
| `<C-e>` | Close the menu |
| `<C-f>` / `<C-d>` | Scroll the docs popup down / up |

---

## 10. Commenting

| Key | VS Code equivalent | What it does |
|---|---|---|
| `Space /` (n) | Ctrl+/ | Toggle a comment on the current line |
| `Space /` (v) | Ctrl+/ | Toggle comments on the selection |
| `gcc` | Ctrl+/ | Built-in: toggle line comment |
| `gc` + motion | — | Comment a range, e.g. `gcap` comments a paragraph |

---

## 11. Moving inside Insert mode (NvChad extras)

| Key | What it does |
|---|---|
| `<C-b>` | Jump to the start of the line |
| `<C-e>` | Jump to the end of the line |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Move left / down / up / right without leaving Insert mode |

---

## 12. Toggles and UI

| Key | What it does |
|---|---|
| `Esc` (n) | Clear search highlighting |
| `Space n` | Toggle line numbers |
| `Space rn` | Toggle relative line numbers (great for `5j`-style jumps) |
| `Space th` | Change theme |
| `Space ch` | NvChad cheatsheet |
| `Space wK` | Show all keymaps (which-key) |
| `Space wk` | Look up the keymaps that start with a given key |
| `:Lazy` | Plugin manager (`U` updates plugins) |
| `:Mason` | LSP/formatter installer |

---

## 13. Core Vim editing (the real superpower)

These aren't NvChad-specific, but you'll use them 100× a day.

### Movement (Normal mode)

| Key | What it does |
|---|---|
| `h` `j` `k` `l` | Left, down, up, right |
| `w` / `b` | Next / previous word |
| `e` | End of the word |
| `0` / `^` / `$` | Start of the line / first character / end of the line |
| `gg` / `G` | Top / bottom of the file |
| `42G` or `:42` | Go to line 42 (Ctrl+G in VS Code) |
| `<C-d>` / `<C-u>` | Scroll half a page down / up |
| `%` | Jump to the matching bracket |
| `{` / `}` | Previous / next paragraph or code block |
| `f x` / `t x` | Jump onto / right before the next `x` on the line (`,` repeats it backwards; `;` would repeat it forwards, but you remapped `;` to `:`) |
| `*` | Search for the word under the cursor |

### Editing (Normal mode)

| Key | What it does |
|---|---|
| `x` | Delete a character |
| `dd` | Delete (cut) the line (Ctrl+Shift+K / Ctrl+X) |
| `yy` | Copy the line |
| `p` / `P` | Paste after / before |
| `u` | Undo (Ctrl+Z) |
| `<C-r>` | Redo (Ctrl+Y) |
| `.` | Repeat the last change (magic!) |
| `cw` | Change the rest of the word (delete it and type) |
| `ciw` | Change the whole word under the cursor |
| `ci"` / `ci(` / `ci{` | Change the text inside quotes / parentheses / braces |
| `di"` / `da(` | Delete inside quotes / around parentheses (including them) |
| `>>` / `<<` | Indent / unindent the line (`>` / `<` in Visual mode) |
| `J` | Join the next line onto this one |
| `~` | Toggle upper/lower case |
| `:m +1` / `:m -2` | Move the line down / up (Alt+↓/↑) |

**Grammar:** `verb + (count) + object`. For example `d3w` = delete 3 words, `yap` = copy a paragraph, `ci(` = change inside parentheses.

### Search & replace

| Key / Command | What it does |
|---|---|
| `/text` | Search forward (`n` next, `N` previous) |
| `?text` | Search backward |
| `:%s/old/new/g` | Replace all in the file (Ctrl+H) |
| `:%s/old/new/gc` | Replace all, asking to confirm each one |

### Multi-cursor alternatives

| Technique | How |
|---|---|
| Column edit | `<C-v>`, select lines with `j`, then `I` to type at the start, `Esc` to apply to every line |
| Change every match | `*` on a word, then `cgn` + type + `Esc`, then `.` to repeat on each next match |
| Run a command on each line | `:%norm A;` appends `;` to every line |

### Marks (bookmarks)

| Key | What it does |
|---|---|
| `ma` | Set mark `a` here |
| `'a` | Jump back to mark `a` |
| `Space ma` | List marks in Telescope |

---

## 14. Git

NvChad ships **gitsigns**: changed lines show in the left gutter. Useful commands:

| Command | What it does |
|---|---|
| `:Gitsigns preview_hunk` | See what changed in this block |
| `:Gitsigns reset_hunk` | Undo the changes in this block |
| `:Gitsigns blame_line` | Who wrote this line |
| `:Gitsigns next_hunk` / `prev_hunk` | Jump between changes |
| `Space gt` | Changed files (Telescope) |
| `Space cm` | Commit history (Telescope) |

> Tip: for a full Git UI like VS Code's Source Control panel, many people add `lazygit` (`brew install lazygit`) and run it in `<A-i>`'s floating terminal.

---

## 15. A 2-week migration plan

1. **Days 1–3:** Run `vimtutor` in your terminal once (30 min). Use only `i`, `Esc`/`jk`, `hjkl`, `w`/`b`, `dd`, `yy`, `p`, `u`, `<C-s>`.
2. **Days 4–7:** Navigate only with `Space ff`, `Space fw`, `gd`, `<C-o>`, `<C-n>`, `Tab`.
3. **Week 2:** Learn text objects (`ciw`, `ci"`, `da(`) and the `.` repeat, and use the terminal toggles (`<A-i>`).
4. Whenever you forget something: press `Space` and wait, or press `Space ch`.
