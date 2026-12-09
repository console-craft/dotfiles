# Shared macOS tool paths for zsh and Bash, including shells without a prompt.
_mac_toolchain_path() {
  local entry search_path remaining new_path mise_shims
  mise_shims="${MISE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mise}/shims"
  new_path=
  for entry in /opt/homebrew/opt/rustup/bin "${CARGO_HOME:-$HOME/.cargo}/bin" \
      "$mise_shims" "$HOME/.local/bin" "$HOME/go/bin" \
      /opt/homebrew/bin /opt/homebrew/sbin; do
    if [ -d "$entry" ]; then
      new_path="${new_path:+$new_path:}$entry"
    fi
  done

  # Drop inherited nvm, standalone Bun and pnpm, and global Vite+ paths so they cannot shadow the intended owners.
  remaining="${PATH:-}"
  while [ -n "$remaining" ]; do
    entry="${remaining%%:*}"
    if [ "$entry" = "$remaining" ]; then
      remaining=
    else
      remaining="${remaining#*:}"
    fi
    case "$entry" in
      '' | "${NVM_DIR:-$HOME/.nvm}"/versions/node/*/bin | "${BUN_INSTALL:-$HOME/.bun}"/bin | \
      "${PNPM_HOME:-$HOME/Library/pnpm}" | "${PNPM_HOME:-$HOME/Library/pnpm}"/bin | \
      "${XDG_DATA_HOME:-$HOME/.local/share}"/vite-plus/bin | \
      "${XDG_DATA_HOME:-$HOME/.local/share}"/vite-plus/fallback-bin) continue ;;
    esac
    search_path=":$new_path:"
    case "$search_path" in
      *":$entry:"*) ;;
      *) new_path="${new_path:+$new_path:}$entry" ;;
    esac
  done
  export PATH="$new_path"
}

_mac_toolchain_path
unset -f _mac_toolchain_path
