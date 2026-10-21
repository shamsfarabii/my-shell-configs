# dotfiles

My shell, editor and tool configs. Each folder is one "package" whose contents mirror `$HOME`,
so `zsh/.zshrc` becomes `~/.zshrc` and `nvim/.config/nvim` becomes `~/.config/nvim`.

| Folder      | What                                   | Lives at                                       |
|-------------|----------------------------------------|------------------------------------------------|
| `zsh`       | `.zshrc`, `.zshenv` (Oh My Zsh + Starship) | `~`                                         |
| `nvim`      | Neovim (NvChad)                        | `~/.config/nvim`                               |
| `tmux`      | `.tmux.conf`                           | `~`                                            |
| `starship`  | Prompt                                 | `~/.config/starship.toml`                      |
| `git`       | `.gitconfig` + work/personal includes, global ignore | `~`, `~/.config/git`             |
| `envman`    | PATH / env / aliases loaded by `.zshrc` | `~/.config/envman`                            |
| `fastfetch` | Welcome screen                         | `~/.config/fastfetch`                          |
| `gh`        | GitHub CLI settings (no auth tokens)   | `~/.config/gh`                                 |
| `ssh`       | SSH host aliases (no keys)             | `~/.ssh/config`                                |
| `claude`    | Claude Code settings                   | `~/.claude`                                    |
| `yabai`, `skhd` | Tiling WM + hotkeys (macOS)        | `~/.config/yabai`, `~/.config/skhd`            |
| `vscode`, `cursor` | Settings, keybindings, snippets, extension list (macOS) | `~/Library/Application Support/*/User` |
| `iterm2`    | iTerm2 preferences (macOS)             | loaded by iTerm2 from this folder              |
| `Brewfile`  | All Homebrew packages, casks and apps  |                                                |

## New machine

```sh
git clone https://github.com/<you>/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh --deps      # Homebrew + Brewfile, Oh My Zsh + plugins, iTerm2, editor extensions, then links
```

Just the links, or only some packages:

```sh
./install.sh             # everything
./install.sh zsh nvim    # only these
```

Any file that already exists is moved to `~/.dotfiles-backup/<timestamp>/` before being replaced
by a symlink. macOS-only packages are skipped automatically on Linux.

Not stored here (copy manually / log in again): SSH keys, `gh auth login`, `~/.aws`,
`rclone.conf`, `.pgpass`.

## Day to day

Once linked, the files in `~` *are* the files in this repo, so just edit as usual and commit:

```sh
cd ~/dotfiles && git add -A && git commit -m "update configs" && git push
```

Refresh generated lists when you install new things:

```sh
brew bundle dump --file=~/dotfiles/Brewfile --force
code --list-extensions > ~/dotfiles/vscode/extensions.txt
```
