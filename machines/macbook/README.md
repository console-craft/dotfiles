# MacBook

The MacBook is the local desktop and remote-development client. It also
supports independent native builds and tests. Start with the [macOS
guidance](../../platforms/macos/README.md) and use the references here for
this machine's choices.

## Toolchain

| Owner | MacBook responsibilities |
| --- | --- |
| Homebrew and Xcode | Native utilities and libraries, SDK and clang, mise, and the macOS desktop components. Keep the macOS-registered Temurin 21 JDK for tools that discover it through `/usr/libexec/java_home`. |
| mise | Node, Bun, npm-backed pnpm, Go, and Neovim. Select the registered Temurin JDK through mise as well. Honor project pins and use a local default outside pinned projects. |
| uv | Python interpreters and Python tools. Use a local default supported by the machine's tools and honor the interpreters selected by projects. Keep the isolated `pynvim` provider and the local Python launcher configured by Neocraft. |
| rustup | Rust and Cargo. This Mac installs the rustup launcher through Homebrew and gives its proxies precedence in the shell. |
| Application or upstream installer | Codex, T3 Code, Rex, Zed, WezTerm, Tailscale, Docker Desktop, and their app-managed settings and updates. |

The [mise reference](home/.config/mise/config.toml) records the package
manager backend and version-file support. Keep the working local tool
selections and project declarations. The npm backend for pnpm is intentional:
it was adopted after release attestation checks failed through the previous
backend. Keep verification enabled. Leave Vite+ project-local. Neocraft uses
mise's Neovim executable and Node provider, uv's Python provider, and its
direct configuration symlink. Mermaid preview is optional and requires a
separate renderer when needed.

Use Hunk for interactive Git paging and split review. The [local Git
reference](home/.gitconfig) contains the Hunk settings to merge with common
Git preferences when Hunk is available. The [home references](home) also
include WezTerm, Rex key bindings, Zed appearance and editor preferences,
Hunk's theme, and selected btop and Fastfetch display settings.

## Agents and remote work

- Codex is the local harness. Use its desktop environment and standalone CLI
  as appropriate. In `~/.agents/skills`, symlink personal skill directories
  from the `skills` checkout individually. For external skills, use
  `rex skill setup --agent codex` and
  `playwright-cli install --skills=agents --global`. Check the help for the
  installed commands before setup and review any hook changes. Keep Codex's
  app-managed settings and the shell's private environment loader local.
- The ThinkPad hosts the primary development environment. The MacBook uses
  Tailscale for private reachability, T3 Code with Codex for remote agent work,
  Rex for remote terminals, and SSH or Zed as appropriate for shell and editor
  work. Keep each connection and authentication record in its owning app or
  private configuration. The public references include the Rex key bindings
  and Zed preferences, with account and remote settings managed locally.
- For a local audit, check command ownership in a fresh shell and the actual
  Codex runner, build a small native target, and check Neovim's providers. For
  an authorized remote check, verify the existing connection and the intended
  remote project independently. Keep local Docker optional for work that
  needs containers.
