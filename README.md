# console-craft/dotfiles

A public reference for how we set up development machines. An agent reads the
guidance for the target, compares it with the live environment, and adapts the
relevant preferences into ordinary local configuration files. The machine can
then run independently of this checkout. See [AGENTS.md](AGENTS.md) for Audit,
Apply, and Capture.

## Find the guidance for your machine

| Layer | Read |
| --- | --- |
| Common | [Shared preferences and toolchain conventions](common/README.md) |
| Platform | [macOS](platforms/macos/README.md) or [Linux](platforms/linux/README.md) |
| Machine | [MacBook](machines/macbook/README.md), [ThinkPad](machines/thinkpad/README.md), or [work WSL](machines/work-wsl/README.md) |

A `home/` directory mirrors paths under `~`. Its files are references in
each tool's native format. Read the applicable layers together and use the
machine's role and existing config to decide what to adapt. App-imported
themes are linked from [common appearance](common/README.md#appearance).
The MacBook references cover the desktop and remote client. The ThinkPad
references cover the primary development and agent host.

`main` now contains the agent-first layout. The
[`legacy-dotfiles` branch](https://github.com/console-craft/dotfiles/tree/legacy-dotfiles)
preserves the original layout. The work WSL checkout tracks that branch at
its existing location, where its symlinks continue to work.

## Repository ownership

- **dotfiles** owns environment preferences, configuration references, and
  machine setup guidance.
- **[skills](https://github.com/console-craft/skills)** owns personally authored
  skills and portable workflow instructions. Symlink individual personal skill
  directories into the intended harness discovery locations. Install and
  maintain external skills through their upstream mechanisms.
- **[nvim-neocraft](https://github.com/console-craft/nvim-neocraft)** owns the
  Neovim distribution. Symlink its checkout directly to `~/.config/nvim`.
  Here we document the surrounding Neovim executable and provider setup.
