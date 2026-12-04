# Merge into the local Zsh startup for a mise, uv, and rustup toolchain.
typeset -U path PATH
path=(
  "$HOME/.local/bin"
  "${MISE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mise}/shims"
  "${CARGO_HOME:-$HOME/.cargo}/bin"
  "$HOME/go/bin"
  $path
)
export PATH
export EDITOR=nvim
export VISUAL=nvim
