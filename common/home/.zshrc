# Set tool paths in the shell startup files appropriate to the machine.
export EDITOR=nvim
export VISUAL=nvim

export ZSH="$HOME/.oh-my-zsh"
if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  ZSH_THEME=""
  plugins=(git zsh-autosuggestions zsh-syntax-highlighting)
  source "$ZSH/oh-my-zsh.sh"
fi

if (( $+commands[eza] )); then
  if [[ $TERM == linux ]]; then
    alias ls='eza -g --icons=never'
    alias tree='eza --tree --icons=never'
  else
    alias ls='eza -g --icons=always'
    alias tree='eza --tree --icons=always'
  fi
fi

if (( $+commands[bat] )); then
  alias cat='bat --italic-text=always --theme=gruvbox-material --paging=never --decorations=never'
  alias less='bat --italic-text=always --theme=gruvbox-material --paging=always --decorations=always'
  alias -g -- --help='--help 2>&1 | bat --language=help --style=plain --color=always'
  export FZF_CTRL_T_OPTS="--preview 'bat --style=numbers --color=always --line-range :500 {}'"
fi

if (( $+commands[fd] )); then
  export FZF_DEFAULT_COMMAND='fd --hidden --follow --type f --type l .'
fi
export FZF_DEFAULT_OPTS='--height 66% --border'

if (( $+commands[fzf] )); then
  source <(fzf --zsh)
fi

# Tab toggles selections. Enter prints paths and can copy them at a terminal.
ff() {
  local selected
  local -a options
  options=(--multi)
  if (( $+commands[bat] )); then
    options+=(--preview 'bat --style=numbers --color=always --line-range :500 {}')
  fi
  selected=$(fzf "${options[@]}") || return
  print -r -- "$selected" || return
  [[ -o interactive && -t 1 ]] || return 0

  if (( $+commands[pbcopy] )); then
    print -rn -- "$selected" | pbcopy
  elif (( $+commands[wl-copy] )) && [[ -n $WAYLAND_DISPLAY ]]; then
    print -rn -- "$selected" | wl-copy
  elif (( $+commands[xclip] )) && [[ -n $DISPLAY ]]; then
    print -rn -- "$selected" | xclip -selection clipboard
  elif (( $+commands[clip.exe] )); then
    print -rn -- "$selected" | clip.exe
  fi
}

export MANPAGER='less -s -M +Gg'
export LESS_TERMCAP_mb=$'\e[1;31m'
export LESS_TERMCAP_md=$'\e[1;34m'
export LESS_TERMCAP_so=$'\e[01;43;30m'
export LESS_TERMCAP_us=$'\e[01;32m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_ue=$'\e[0m'
export GROFF_NO_SGR=1

if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh --cmd cd)"
fi
cdir() {
  builtin cd "$@"
}

if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi
if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi

# Gruvcraft in interactive T3 Code terminals.
if [[ ${TERM_PROGRAM:-} == t3code && -t 1 ]]; then
  _gruvcraft_helper="${XDG_CONFIG_HOME:-$HOME/.config}/gruvcraft/t3code-terminal-palette.sh"
  if [[ -r "$_gruvcraft_helper" ]]; then
    sh "$_gruvcraft_helper" dark
  fi
  unset _gruvcraft_helper
fi
