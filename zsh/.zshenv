# zsh-syntax-highlighting: Brew (macOS), Oh My Zsh custom plugins, or distro packages (Fedora, etc.)
if [[ -z "${ZSH_HIGHLIGHT_HIGHLIGHTERS_DIR:-}" ]]; then
  for _zsh_hl_dir in \
    /opt/homebrew/share/zsh-syntax-highlighting/highlighters \
    /usr/local/share/zsh-syntax-highlighting/highlighters \
    "${HOME}/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting/highlighters" \
    /usr/share/zsh-syntax-highlighting/highlighters
  do
    if [[ -d "$_zsh_hl_dir" ]]; then
      export ZSH_HIGHLIGHT_HIGHLIGHTERS_DIR="$_zsh_hl_dir"
      break
    fi
  done
  unset _zsh_hl_dir
fi