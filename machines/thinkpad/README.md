# ThinkPad

The ThinkPad is the primary development and agent host: an always-on, headless
Ubuntu Server machine. A development account owns workspaces and user services;
administration and recovery belong to a separate account. Start with the
[common preferences](../../common/README.md) and [Linux guidance](../../platforms/linux/README.md).

## Development environment

| Owner | ThinkPad responsibilities |
| --- | --- |
| Distribution packages | Zsh, Git, GitHub CLI, native utilities and build dependencies. Local `bat` and `fd` names resolve to packaged `batcat` and `fdfind`. |
| mise | Node.js, Bun, pnpm, Go, Temurin Java, Neovim, Tree-sitter, OpenCode, and supported standalone tools such as Playwright CLI and screen-relay. |
| uv | Python interpreters, project environments, and isolated tools. The development account's `python` and `python3` lead to uv-managed Python; Ubuntu tools retain their system Python. |
| rustup | Rust and Cargo, with project toolchain overrides where declared. |
| Native or upstream installers | T3 Code, Codex, Claude Code, Rex, and the current user-local Hunk installation. |
| Docker packages and user service | Rootless Docker for development, with Compose and Buildx. The system daemon and socket are inactive in this setup. |

Use the project's declared versions and lockfiles. The ThinkPad currently uses
mise's default `aqua:pnpm/pnpm` backend and selects Java through mise. The MacBook's
npm-backed pnpm and macOS-registered JDK are local compatibility choices.
Keep package verification enabled and treat any existing package-specific
exception as local.

Zsh, Oh My Zsh, and Starship provide the interactive shell. Use the Linux
[`.zshenv` reference](../../platforms/linux/home/.zshenv) for early paths. T3's
user service supplies mise shims, the user bin, and Cargo's bin in its own
environment. Bare Bash with a minimal inherited PATH does not pick those up
from Zsh. Check command precedence and project version selection from a fresh
shell and the worker or service that actually runs the command.

Keep the [Neocraft configuration](https://github.com/console-craft/nvim-neocraft)
linked directly at `~/.config/nvim`. Use mise's Neovim and its Node and
Tree-sitter tools, with the isolated uv Python provider. The accepted baseline
passed the Python and Tree-sitter checks and recorded a deferred
`FileExplorer` startup error.

## Appearance and review

Keep the [shared Starship palette](../../common/home/.config/starship.toml)
and [bat theme](../../common/home/.config/bat/config). The ThinkPad prompt
adds the runtime hostname over SSH so a remote shell is recognizable;
leave that module conditional. The local bat config also enables italics.
Use the [ThinkPad Hunk preferences](home/.config/hunk/config.toml) for automatic
layout and the built-in GitHub dark theme. The MacBook's split review,
Gruvcraft theme, and larger Git diff context stay with its references.
Interactive Zsh and the non-interactive runner reach the same Hunk
installation through different PATH entries.

## Agent work and skills

T3 Code is the control plane. It starts and manages **OpenCode, Codex, and
Claude Code** for individual threads. OpenCode is an established general-purpose
option; choose the harness, model, and reasoning effort for the task. Leave
independent harness servers off unless a separate workflow needs one.

The coordinator stays focused on decisions, priorities, and results. Queue
substantial work as visible top-level T3 threads: repository work in its
project, cross-project host and infrastructure work in the separate non-Git
Operator project. Reuse a suitable thread for related work and isolate
concurrent repository changes in Git worktrees when needed. The Operator
acts within the development account and escalates administrative work to
the administrator.

Link personal skills individually in `~/.agents/skills/` for OpenCode and
Codex. Expose the intended subset in `~/.claude/skills/` through individual
links. Inspection found individual personal links in the shared directory;
Claude Code links to a subset of those entries. Treat the subset as the
observed installation and verify discovery in each harness when changing it.
Rex and Playwright CLI have upstream-managed skill directories; screen-relay's
skill links to its installed package. Superpowers and Ponytail are
harness-managed plugins. Shared workflow guidance assigns intent preflight
to Clarify Intent, workflow sequencing to Superpowers, and implementation
simplicity to Ponytail. OpenCode loads shared guidance through the `instructions`
list in its global config, Claude Code through rules, and Codex through a
trusted startup hook. Keep machine policy, auth, and hook trust local.

Merge the [OpenCode search preference](home/.config/opencode/opencode.json)
into its user config. OpenCode uses TinyFish for ordinary searches; the
native harnesses retain their native search. Use upstream keyless Exa for
emerging tools, niche projects, alternatives, or an independent check when
needed. Use one provider for ordinary searches, make keyless Exa calls
serially, and use native search or defer if rate-limited.

## Remote access, browsers, and desktops

- The [MacBook](../macbook/README.md) is the main remote client; mobile clients
  can also reach T3 and Rex. Tailscale provides private encrypted transport.
  Use T3 for agent work, Rex for terminals that outlive a client, and SSH or
  Zed for shell and editor work. Keep routes and access details private.
  Adapt the [shared Rex bindings](../../common/home/.config/rex/init.lua)
  to the client.
- Use T3's collaborative browser for visual development and Playwright CLI
  for repeatable test and debug sessions. The
  [Playwright CLI reference](home/.playwright/cli.config.json) selects managed
  Chromium with its sandbox enabled. Ubuntu's administrator owns the browser
  confinement profiles. Keep host restrictions enabled and verify Chromium
  sandboxing from the actual runner after browser or host policy changes.
- Screen-relay runs a persistent virtual XFCE/X11 desktop and offers
  Sway/Wayland as an on-demand user service. Neither requires a physical
  graphical login. Use relay sessions for screenshots, input, and shared
  viewing; keep viewer access private. Use a React inspection tool or
  native accessibility tooling on demand when ordinary browser or desktop
  controls cannot observe what the task needs.

## Maintenance and recovery

Persistent services use the development account's systemd user manager with
lingering. T3 Code, XFCE, rootless Docker, and the Rex socket are available
at boot; the socket activates Rex on demand. Harnesses, browser previews,
and Sway start when needed. Check boot recovery from a separate client and
verify that services came up before login. The reboot baseline exercised all
three T3 harnesses, Rex command execution, rootless Docker, T3 browser preview,
sandboxed Playwright, XFCE viewing, and Sway application launch. The reboot
checks did not cover SSH authentication or XFCE viewing from a separate
client, Zed reconnection, or end-to-end Sway streaming.

The development account has no general administrative access. Coordinate
bounded package maintenance only when authorized. Preserve locally managed
configuration, report service disruption or a required reboot, and leave
repair and reboot decisions to the administrator. Drain queued work, save
interactive state, and quiesce writers before major maintenance or a
full-environment checkpoint. The administrator takes manual Timeshift
checkpoints to removable storage, including both account homes, and restores
normal services afterward. Verify recovery separately. The backup disk is
independent of normal boot; keep recovery media and snapshots private.
