# Common preferences

These are the initial shared conventions. Compare them with local usage
during an audit, especially on machines whose configurations have yet to be
captured.

## Tool ownership

- Use the platform package manager for native utilities, libraries, and build
  dependencies. Use mise where adopted to select project runtimes and tools.
  Honor project version files and lockfiles. Machine defaults are for work
  outside projects that declare their own versions.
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
  credential helpers, and URL rewrites local.

The [shell reference](home/.zshrc) assumes the machine has already made its
tool paths visible. The Starship and bat references in [`home/.config/`](home/.config)
use a Nerd Font for prompt glyphs and include the bat theme asset. Rebuild
bat's theme cache after installing or changing a custom theme.

## Agent and remote workflows

Use the same tool ownership rules for agent-launched commands. Verify the
runner's real environment when command resolution differs from an interactive
shell. Find personal skill sources in the separate skills repository and
follow each harness's discovery rules. Let upstream tooling own bundled
skills, hooks, and plugins.

Keep SSH aliases, key selection, tailnet details, application connections,
and any fleet inventory in local or private configuration. Use SSH for
shell and editor access and for local forwarding of development services.
When an app runs remotely, check which host serves the frontend, API, and
hot-reload connection before choosing which ports to forward. Consult
installed remote-workflow skills for client-specific steps.
