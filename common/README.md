# Common preferences

These conventions are shared by the MacBook and ThinkPad. Compare them with
local usage before applying them to another machine.

## Tool ownership

- Use the platform package manager for native utilities, libraries, and build
  dependencies. Prefer mise for Node.js, Bun, pnpm, Go, Neovim, and other
  supported development tools. Give each command on PATH a clear owner and
  preserve platform-specific choices where tools depend on them.
- Honor project version files and lockfiles. Machine defaults are for work
  outside projects that declare their own versions. Verify that both the
  interactive shell and the actual runner honor the project's version files.
- Use uv for Python interpreters, project environments, and isolated tools.
  Prefer `uv add`, `uv run`, `uvx` and `uv tool install`. Use
  `python -m pip` when pip is specifically required.
- Use rustup for Rust toolchains and Cargo. Project toolchain files govern
  projects that carry them.
- A native package may bring a runtime for its own use. Check command
  resolution and existing consumers before retiring an older installation.
  Keep artifact verification enabled when changing a backend or installer.
- Keep project tooling such as Vite+, ESLint, and Prettier in the project when
  it declares them. Machine-wide utilities can have a separate owner.

## Shell, Git, and development utilities

- Use zsh with Oh My Zsh for Git aliases, autosuggestions, and syntax
  highlighting. Starship supplies a two-line Gruvbox prompt. Use Neovim as
  `EDITOR` and `VISUAL`.
- Use ripgrep for text search, fd for file discovery, eza for listings, bat
  for highlighted files and help, fzf for selection and previews, and zoxide
  for directory jumping. On a Linux virtual console, use icon-free listings.
  The zsh reference includes `ff`: successful selections print only paths
  when stdout is redirected, piped, or captured. At an interactive terminal,
  it also copies to a local clipboard when available. Cancelling leaves
  stdout empty and returns the picker's status.
- Prefer `main` for newly initialized Git repositories, rebase on pull,
  reuse recorded conflict resolutions, and use patience diffs with moved
  lines highlighted. Merge the portable [Git preferences](home/.gitconfig)
  into the local config. Keep identities, account-specific includes, signing,
  credential helpers, and URL rewrites local. Both machines use
  `core.pager = hunk pager`; set it only where Hunk is available. Diff context
  and Hunk's appearance and layout are machine preferences.

The [shell reference](home/.zshrc) assumes the machine has already made its
tool paths visible. Use the shared [Rex key bindings](home/.config/rex/init.lua)
with modifiers that work on the actual client. Keep connection settings in Rex.

## Keyboard editing

Use Ctrl+A/C/X/V/Z for select all, copy, cut, paste, and undo on GUI editing
surfaces. In terminals, preserve the native Ctrl chords, including Ctrl+C
for interrupt and Ctrl+Z for job suspension. Use Ctrl+Shift+C/V for terminal
copy and paste. Prefer bindings that follow pane focus when an app contains
both editing surfaces and a terminal.

## Appearance

The [Gruvbox Starship palette](home/.config/starship.toml) and
[Gruvbox Material bat theme](home/.config/bat/themes/gruvbox-material.tmTheme)
are shared. Use a Nerd Font in the terminal client for prompt glyphs and
rebuild bat's theme cache after changing its theme. Neocraft owns its own
Gruvcraft colorscheme. Terminal, editor, and Hunk presets can differ by
machine; see the [MacBook](../machines/macbook/README.md#appearance-and-review)
and [ThinkPad](../machines/thinkpad/README.md#appearance-and-review) choices.

[Gruvcraft for T3 Code](appearance/t3code-gruvcraft.json) sets light and dark
UI colors, syntax highlighting, chat Markdown, and terminal surface colors.
The [companion WebP](appearance/t3code-gruvcraft.webp) appears in new threads
until the first message.

- On a T3 Code host that publishes environment themes, copy the JSON and
  WebP together into its `themes/` directory, typically
  `~/.t3/userdata/themes/`. Select the published theme in **Settings →
  Appearance**. An existing locally imported Gruvcraft theme with the same
  ID takes precedence.
- For a local desktop import, run the command below from the repository root.
  Import the result from **Settings → Appearance → Import theme** and choose
  **Update existing** if Gruvcraft is already installed. This packages the
  wallpaper for the import dialog.

```sh
python3 common/appearance/export-t3code-gruvcraft.py > /tmp/t3code-gruvcraft.json
```

The [dark](appearance/Gruvcraft%20Dark) and [light](appearance/Gruvcraft%20Light)
Ghostty-format palettes supply the same sixteen ANSI colors to T3 Code,
Rex, and WezTerm. Copy both files into `${XDG_CONFIG_HOME:-$HOME/.config}/gruvcraft/`
on the T3 Code shell host and on the Mac that runs the desktop terminals.

For T3 Code, copy [`t3code-terminal-palette.sh`](appearance/t3code-terminal-palette.sh)
into the same directory on the shell host and merge the Gruvcraft block
from the [zsh reference](home/.zshrc) into its interactive zsh configuration.
New T3 Code shells start with the dark palette. The helper also accepts
`light` and `reset` for the current terminal. See the [MacBook appearance
settings](../machines/macbook/README.md#appearance-and-review) for Rex and WezTerm.

## Agent and remote workflows

The MacBook and ThinkPad share [agent workflow guidance](agent-workflows.md)
for personality, engineering workflow, and personal model usage.

Use the same tool ownership rules for agent-launched commands. Put required
paths in the runner's environment and verify ownership and project version
selection there and in a fresh interactive shell. Interactive activation
can improve completion and prompt behavior; it shouldn't be a prerequisite
for automation.

Link each personally authored skill directory from the
[skills repository](https://github.com/console-craft/skills) into the intended
harness discovery directory. Keep each discovery directory available for
other owners. Use upstream setup or the harness plugin mechanism for bundled
skills, hooks, and plugins; inspect hook changes through the harness's trust
mechanism.

Keep SSH aliases, key selection, tailnet details, application connections,
and any fleet inventory in local or private configuration. Use SSH for
shell and editor access and for local forwarding of development services.
When an app runs remotely, check which host serves the frontend, API, and
hot-reload connection before choosing which ports to forward. Consult
installed remote-workflow skills for client-specific steps.
