if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi

toolchain_path="${XDG_CONFIG_HOME:-$HOME/.config}/shell/toolchain-path.sh"
[ ! -r "$toolchain_path" ] || . "$toolchain_path"
unset toolchain_path
