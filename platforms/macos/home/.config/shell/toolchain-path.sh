# Apple Silicon paths shared by zsh and Bash, including shells without a prompt.
_mac_toolchain_path() {
  local entry remaining new_path mise_shims
  mise_shims="${MISE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mise}/shims"
  new_path=

  for entry in /opt/homebrew/opt/rustup/bin "${CARGO_HOME:-$HOME/.cargo}/bin" \
      "$mise_shims" "$HOME/.local/bin" "$HOME/go/bin" \
      /opt/homebrew/bin /opt/homebrew/sbin; do
    if [ -d "$entry" ]; then
      new_path="${new_path:+$new_path:}$entry"
    fi
  done

  # Preserve inherited search paths, skipping duplicates and empty entries.
  remaining="${PATH:-}"
  while [ -n "$remaining" ]; do
    entry="${remaining%%:*}"
    if [ "$entry" = "$remaining" ]; then
      remaining=
    else
      remaining="${remaining#*:}"
    fi
    case ":$new_path:" in
      *":$entry:"*) ;;
      *) [ -z "$entry" ] || new_path="${new_path:+$new_path:}$entry" ;;
    esac
  done
  export PATH="$new_path"
}

_mac_toolchain_path
unset -f _mac_toolchain_path
