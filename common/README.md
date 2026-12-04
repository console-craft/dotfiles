# Common preferences

These conventions are shared by the MacBook and ThinkPad. Compare them with
local usage before applying them to another machine.

## Tool ownership

- Use the platform package manager for native utilities, libraries, and build
  dependencies. Where adopted, prefer mise for supported runtimes and standalone
  developer tools. Check the project's version files and lockfiles; machine
  defaults apply outside projects that declare their own versions. Check version
  file support before assuming a shell or runner honors a project pin.
- Use uv for Python interpreters, project environments, and isolated tools.
  Prefer `uv add`, `uv run`, `uvx` and `uv tool install`. Use
  `python -m pip` when pip is specifically required.
- Use rustup for Rust toolchains and Cargo. Project toolchain files govern
  projects that carry them.
- Give each command on PATH a clear owner. A native package may still bring
  a dependency runtime for its own use. Check command resolution and existing
  consumers before retiring an older installation. Keep artifact verification
  enabled when changing a backend or installer.
- Keep project tooling such as Vite+, ESLint, and Prettier in the project when
  it declares them. Machine-wide utilities can have a separate owner.

## Shell, Git, and development utilities

- Use zsh with Oh My Zsh for Git aliases, autosuggestions, and syntax
  highlighting. Starship supplies a two-line Gruvbox prompt. Use Neovim as
  `EDITOR` and `VISUAL`.
- Use ripgrep for text search, fd for file discovery, eza for listings, bat
  for highlighted files and help, fzf for selection and previews, and zoxide
  for directory jumping. On a Linux virtual console, use icon-free listings.
  The zsh reference includes `ff`, which prints selected paths and copies
  them when a local clipboard command is available.
- Prefer `main` for newly initialized Git repositories, rebase on pull,
  reuse recorded conflict resolutions, and use patience diffs with moved
  lines highlighted. Merge the portable [Git preferences](home/.gitconfig)
  into the local config. Keep identities, account-specific includes, signing,
  credential helpers, and URL rewrites local. Both machines use
  `core.pager = hunk pager`; set it only where Hunk is available. Diff context
  and Hunk's appearance and layout are machine preferences.

The [shell reference](home/.zshrc) assumes the machine has already made its
tool paths visible. Both machines use the same [Starship palette](home/.config/starship.toml)
and [bat theme](home/.config/bat/themes/gruvbox-material.tmTheme). The terminal
client needs a Nerd Font for prompt glyphs. Rebuild bat's theme cache after
installing or changing a custom theme. The shared [Rex key bindings](home/.config/rex/init.lua)
come from matching configs on both machines; check modifiers on the actual
client and keep connection settings in Rex.

## Agent and remote workflows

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
