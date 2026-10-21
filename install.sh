#!/usr/bin/env bash
# Bootstrap a machine from this dotfiles repo.
#
#   ./install.sh            link every package
#   ./install.sh zsh nvim   link only the named packages
#   ./install.sh --deps     also install Homebrew, Brewfile, Oh My Zsh + plugins, iTerm2 prefs
#
# Each package folder mirrors $HOME. Existing files are moved to ~/.dotfiles-backup/<timestamp>/
# before being replaced by a symlink, so nothing is ever lost.

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
IS_MAC=$([[ "$(uname)" == "Darwin" ]] && echo 1 || echo 0)

# Packages linked as whole directories (so new files inside are tracked automatically).
DIR_LINKS=(".config/nvim")
# Packages that only make sense on macOS.
MAC_ONLY=(yabai skhd vscode cursor iterm2)
# Folders that are not symlink packages.
SKIP=(iterm2)

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
contains() { local x; for x in "${@:2}"; do [[ "$x" == "$1" ]] && return 0; done; return 1; }

link() {
  local src="$1" dest="$2"
  if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then return; fi
  if [[ -e "$dest" || -L "$dest" ]]; then
    mkdir -p "$BACKUP/$(dirname "${dest#$HOME/}")"
    mv "$dest" "$BACKUP/${dest#$HOME/}"
    echo "    backed up ~/${dest#$HOME/}"
  fi
  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
  echo "    linked ~/${dest#$HOME/}"
}

link_package() {
  local pkg="$1" dir="$DOTFILES/$1"
  info "$pkg"
  # Whole-directory links first.
  local d
  for d in "${DIR_LINKS[@]}"; do
    [[ -d "$dir/$d" ]] && link "$dir/$d" "$HOME/$d"
  done
  # Then every remaining file individually.
  while IFS= read -r -d '' f; do
    local rel="${f#$dir/}" skip=0
    for d in "${DIR_LINKS[@]}"; do [[ "$rel" == "$d/"* ]] && skip=1; done
    [[ "$rel" == "extensions.txt" ]] && skip=1
    ((skip)) || link "$f" "$HOME/$rel"
  done < <(find "$dir" -type f ! -name .DS_Store -print0)
}

install_deps() {
  if ((IS_MAC)); then
    if ! command -v brew >/dev/null; then
      info "Installing Homebrew"
      /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
      eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
    info "Installing Brewfile packages"
    brew bundle --file="$DOTFILES/Brewfile" || echo "    some Brewfile entries failed; continuing"
  fi

  if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    info "Installing Oh My Zsh"
    RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  fi
  local custom="$HOME/.oh-my-zsh/custom/plugins" p
  for p in zsh-autosuggestions zsh-syntax-highlighting; do
    [[ -d "$custom/$p" ]] || git clone --depth 1 "https://github.com/zsh-users/$p" "$custom/$p"
  done

  if ((IS_MAC)); then
    info "Pointing iTerm2 at the prefs in this repo"
    defaults write com.googlecode.iterm2 PrefsCustomFolder -string "$DOTFILES/iterm2"
    defaults write com.googlecode.iterm2 LoadPrefsFromCustomFolder -bool true

    for ext in vscode:code cursor:cursor; do
      local list="$DOTFILES/${ext%%:*}/extensions.txt" cli="${ext##*:}"
      if [[ -f "$list" ]] && command -v "$cli" >/dev/null; then
        info "Installing ${ext%%:*} extensions"
        xargs -n1 "$cli" --install-extension < "$list" || true
      fi
    done
  fi
}

main() {
  local deps=0 pkgs=() a
  for a in "$@"; do [[ "$a" == "--deps" ]] && deps=1 || pkgs+=("$a"); done
  ((deps)) && install_deps

  if ((${#pkgs[@]} == 0)); then
    for a in "$DOTFILES"/*/; do pkgs+=("$(basename "$a")"); done
  fi
  for a in "${pkgs[@]}"; do
    contains "$a" "${SKIP[@]}" && continue
    if ! ((IS_MAC)) && contains "$a" "${MAC_ONLY[@]}"; then info "$a (skipped: macOS only)"; continue; fi
    [[ -d "$DOTFILES/$a" ]] || { echo "unknown package: $a" >&2; exit 1; }
    link_package "$a"
  done

  [[ -d "$BACKUP" ]] && info "Old files saved in $BACKUP"
  info "Done. Open a new terminal (or run: source ~/.zshrc)"
}

main "$@"
