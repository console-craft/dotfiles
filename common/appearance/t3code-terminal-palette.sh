#!/bin/sh

case "${1:-}" in
  dark) theme='Gruvcraft Dark' ;;
  light) theme='Gruvcraft Light' ;;
  reset) ;;
  *) printf 'Usage: sh t3code-terminal-palette.sh dark|light|reset\n' >&2; exit 2 ;;
esac

if [ "${TERM_PROGRAM:-}" != t3code ] || [ ! -t 1 ]; then
  printf 'Run this in an interactive T3 Code terminal.\n' >&2
  exit 1
fi

if [ "$1" = reset ]; then
  # Reset only the sixteen palette entries changed here.
  printf '\033]104;0;1;2;3;4;5;6;7;8;9;10;11;12;13;14;15\033\\'
  exit
fi

palette_file="$(dirname "$0")/$theme"
palette=$(awk -F '[[:space:]=]+' '
  $1 == "palette" && $2 ~ /^(0|[1-9]|1[0-5])$/ &&
    $3 ~ /^#[0-9A-Fa-f]+$/ && length($3) == 7 {
      colors[$2] = $3
  }
  END {
    for (i = 0; i < 16; i++) {
      if (!(i in colors)) exit 1
      printf ";%d;%s", i, colors[i]
    }
  }
' "$palette_file") || {
  printf 'Cannot read a complete ANSI palette from %s\n' "$palette_file" >&2
  exit 1
}
printf '\033]4%s\033\\' "$palette"
