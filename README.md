# my-configs

All my settings for the terminal, shell, Neovim, editors and macOS tools, kept in one place.
Clone this repo on any computer, run one command, and everything is set up the way I like it.

---

## Quick start (new computer)

```sh
# 1. Log in to GitHub (this repo is private)
gh auth login

# 2. Download this repo
gh repo clone shamsfarabii/my-configs ~/dotfiles

# 3. Install everything and apply the configs
cd ~/dotfiles
./install.sh --deps
```

Then open a new terminal window. Done.

> No `gh` yet? On a fresh Mac, install Homebrew first from https://brew.sh,
> then run `brew install gh`.

---

## How it works (in plain words)

1. **Every config file is stored in this repo**, sorted into one folder per tool (`zsh`, `nvim`, `git`, …).
2. **Inside each folder, files are laid out exactly as they sit in your home folder (`~`).**
   For example:

   | File in this repo                     | Where it ends up             |
   |---------------------------------------|------------------------------|
   | `zsh/.zshrc`                          | `~/.zshrc`                   |
   | `nvim/.config/nvim/`                  | `~/.config/nvim/`            |
   | `starship/.config/starship.toml`      | `~/.config/starship.toml`    |

3. **`install.sh` creates shortcuts (symlinks)** from those places back into this repo.
   So `~/.zshrc` is really just a pointer to `~/dotfiles/zsh/.zshrc`.
4. **Because of that, editing a config edits the repo.** Change your `.zshrc` like normal,
   then commit and push. Every other computer gets the change with `git pull`.

Nothing gets lost: if a file already exists, the script moves it to
`~/.dotfiles-backup/<date-time>/` before putting the link in its place.

---

## What's inside

| Folder      | What it configures                                      |
|-------------|---------------------------------------------------------|
| `zsh`       | Shell: Oh My Zsh, plugins, aliases, PATH                |
| `envman`    | Extra PATH / environment variables loaded by zsh        |
| `starship`  | The terminal prompt                                     |
| `fastfetch` | The system-info welcome screen in iTerm2                |
| `tmux`      | Terminal multiplexer (mouse, Vim-style pane moves)      |
| `nvim`      | Neovim (based on NvChad)                                |
| `git`       | Git name/email; switches work vs. personal automatically |
| `gh`        | GitHub CLI preferences                                  |
| `ssh`       | SSH shortcuts like `ssh fedora-home` (no keys!)         |
| `claude`    | Claude Code settings                                    |
| `vscode`    | VS Code settings, keybindings, snippets, extension list |
| `cursor`    | Cursor settings and keybindings                         |
| `yabai`     | Tiling window manager *(macOS)*                         |
| `skhd`      | Keyboard shortcuts for yabai *(macOS)*                  |
| `iterm2`    | iTerm2 terminal preferences *(macOS)*                   |
| `Brewfile`  | Every app and tool installed with Homebrew              |
| `install.sh`| The setup script                                        |

---

## Using `install.sh`

| Command                     | What it does                                            |
|-----------------------------|---------------------------------------------------------|
| `./install.sh --deps`       | Full setup: installs apps/tools, then links all configs |
| `./install.sh`              | Only links the configs (no installing)                  |
| `./install.sh zsh nvim`     | Only links the folders you name                         |

`--deps` installs:
- **Homebrew** and everything in the `Brewfile`
- **Oh My Zsh** plus the `zsh-autosuggestions` and `zsh-syntax-highlighting` plugins
- **iTerm2** preferences (iTerm2 is told to load them from this repo)
- **VS Code / Cursor extensions** from `extensions.txt`

It's safe to run again anytime. Things that are already set up are skipped.
On Linux, the macOS-only folders are skipped automatically.

---

## Everyday use

**Changed a config? Save it to GitHub:**

```sh
cd ~/dotfiles
git add -A
git commit -m "describe what you changed"
git push
```

**Get the latest configs on another computer:**

```sh
cd ~/dotfiles && git pull
```

(New files need `./install.sh` again. Edits to existing files show up instantly.)

**Installed new apps or extensions? Update the lists:**

```sh
brew bundle dump --file=~/dotfiles/Brewfile --force
code --list-extensions > ~/dotfiles/vscode/extensions.txt
```

**Adding a new tool's config:** make a folder, mirror the path from `~`, then run the script.

```sh
# example: ~/.config/kitty/kitty.conf
mkdir -p ~/dotfiles/kitty/.config/kitty
mv ~/.config/kitty/kitty.conf ~/dotfiles/kitty/.config/kitty/
~/dotfiles/install.sh kitty
```

---

## Not stored here (on purpose)

These are passwords or private keys and must **never** go on GitHub. Set them up by hand:

| What                     | How to set it up on a new computer              |
|--------------------------|-------------------------------------------------|
| SSH keys (`~/.ssh/*`)    | Copy them over securely, or make new ones       |
| GitHub CLI login         | `gh auth login`                                 |
| AWS credentials          | `aws configure`                                 |
| rclone remotes           | `rclone config`                                 |
| Postgres password file   | Recreate `~/.pgpass`                            |

The `.gitignore` blocks the common secret files, but always double-check
with `git status` before you push.

---

## Undo / troubleshooting

- **Want an old file back?** Look in `~/.dotfiles-backup/`. Each run has its own dated folder.
- **Is a file linked?** `ls -l ~/.zshrc` shows `-> /Users/.../dotfiles/zsh/.zshrc` if it is.
- **Shell looks broken after setup?** Open a new terminal. If a tool is missing, run
  `brew bundle --file=~/dotfiles/Brewfile`.
- **`git push` says "Repository not found"?** Git is using the wrong GitHub account.
  Use the personal SSH remote:
  `git remote set-url origin git@github.com-personal:shamsfarabii/my-configs.git`
