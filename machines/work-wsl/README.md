# Work WSL

The work WSL checkout tracks
[`legacy-dotfiles`](https://github.com/console-craft/dotfiles/tree/legacy-dotfiles)
at its existing location. The existing symlinks still resolve in that layout.
Keep that checkout on `legacy-dotfiles` until a separate WSL environment
migration is authorized. Use `main` for the agent-first references.

Use the Linux guidance to distinguish WSL behavior from settings owned by
Windows or managed by work. Before a future migration, inventory the links
and their consumers, preserve private and employer-managed settings, and
verify the shell, tooling, and Windows integration against local
replacements before switching any links. Keep corporate hostnames, identities,
repositories, and network settings out of this public repository.

Model, provider, and billing choices on work WSL follow employer policy.
The personal model defaults and authorizations apply to the MacBook and
ThinkPad.
