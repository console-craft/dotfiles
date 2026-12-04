# Work WSL

The work WSL environment still depends on symlinks into the legacy layout on
`main`. Keep that checkout on `main` and preserve its active targets.
This redesign branch serves as guidance for a future, separately authorized
migration.

Use the Linux guidance to distinguish WSL behavior from settings owned by
Windows or managed by work. Before a future migration, inventory the links
and their consumers, preserve private and employer-managed settings, and
verify the shell, tooling, and Windows integration against local
replacements before switching any links. Keep corporate hostnames, identities,
repositories, and network settings out of this public repository.

Model, provider, and billing choices on work WSL follow employer policy.
The personal model defaults and authorizations apply to the MacBook and
ThinkPad.
