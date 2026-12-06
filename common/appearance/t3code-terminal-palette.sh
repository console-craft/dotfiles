#!/bin/sh

case "${1:-}" in
  dark)
    colors='2b2a29 de9880 bac584 d6b37b 83a598 d4a599 7daea3 d4be98
            8b7d71 f4b39b d2dda0 efd094 a3c4ba ebc0b4 a1cdc2 fef5db'
    ;;
  light)
    colors='3c3836 b74444 656f2a 985d08 45707a 8f587c 467356 654735
            75685d 9d0006 59651e 864e07 076678 8f3f71 376848 4f3829'
    ;;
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
else
  printf '\033]4'
  index=0
  for color in $colors; do
    printf ';%s;#%s' "$index" "$color"
    index=$((index + 1))
  done
  printf '\033\\'
fi
