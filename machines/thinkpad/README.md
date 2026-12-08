# ThinkPad

The ThinkPad is the primary development and agent host: headless Ubuntu Server
running on AC with the lid closed. A development account owns workspaces and
user services; administration and recovery belong to a separate account.
Start with the [common preferences](../../common/README.md) and
[Linux guidance](../../platforms/linux/README.md).

## Headless operation

- The administrator configures logind to ignore lid events on battery,
  external power, and when docked, and to take no action on idle. The sleep,
  suspend, hibernate, hybrid sleep, and suspend-then-hibernate targets are
  masked. Check those effective policies before relying on lid-closed access.
- Use the development account's systemd user manager with lingering. Enable
  T3 Code, the XFCE relay, rootless Docker, and the Rex **socket** at boot.
  Rex itself is socket-activated; Sway, harnesses, and browser previews start
  on demand. A graphical or SSH login is not needed to start the user manager.
- After an authorized reboot, compare boot service activation times with the
  first login. From a separate client, verify private connectivity and SSH.
  Exercise a fresh T3 worker for each harness in scope, a Rex command, the
  rootless Docker endpoint, and the relevant browser or desktop paths.
  For desktop checks, stream and interact from the remote client.

## Development environment

| Owner | ThinkPad responsibilities |
| --- | --- |
| Distribution packages | Zsh, Git, GitHub CLI, native utilities and build dependencies. Local `bat` and `fd` names resolve to packaged `batcat` and `fdfind`. |
| mise | Node.js, Bun, pnpm, Go, Temurin Java, Neovim, Tree-sitter, and supported standalone tools such as Playwright CLI and screen-relay. |
| uv | Python interpreters, project environments, and isolated tools. The development account's `python` and `python3` lead to uv-managed Python; Ubuntu tools retain their system Python. |
| rustup | Rust and Cargo, with project toolchain overrides where declared. |
| Native or upstream installers | T3 Code, Codex, Claude Code, Rex, and a user-local Hunk installation. |
| Docker packages and user service | Rootless Docker for development, with Compose and Buildx. |

Use the project's declared versions and lockfiles. The ThinkPad uses mise's
default `aqua:pnpm/pnpm` backend and mise-managed Java. Keep artifact
verification enabled and treat any package-specific exception as local.

Zsh, Oh My Zsh, and Starship provide the interactive shell. Use the Linux
[`.zshenv` reference](../../platforms/linux/home/.zshenv) for early paths.
Set the T3 service PATH explicitly: user bin first, then mise shims,
Cargo and Go bins, then system paths. This works independently of shell
startup, including direct execution and non-interactive Bash. Check
resolution and versions in a fresh shell and in an actual T3 worker.
Run from the project directory so the shims see its pins; use `mise exec`
from there when the launcher cannot inherit the shims.

Keep the [Neocraft configuration](https://github.com/console-craft/nvim-neocraft)
linked directly at `~/.config/nvim`. Use mise's Neovim and its Node and
Tree-sitter tools, with the isolated uv Python provider. Check startup,
provider health, and a Tree-sitter parser from the editor actually in use.

Use the Docker CLI's `rootless` context pointing at the development account's
`$XDG_RUNTIME_DIR/docker.sock`. A client that needs a direct endpoint should
use that same socket. The administrator owns system prerequisites (`uidmap`,
subordinate UID/GID ranges, and rootless Docker packages); the development
account owns the rootless user service. Verify the resolved endpoint and
`rootless` under `docker info` security options from the real runner, then
check Compose and Buildx. The system daemon and socket stay off unless
explicitly opted in for a separate need; do not fall back to them.

## Appearance and review

Keep the [shared Starship palette](../../common/home/.config/starship.toml)
and [bat theme](../../common/home/.config/bat/config). The ThinkPad prompt
adds the runtime hostname over SSH; leave that module conditional. The local
bat config enables italics. The [Hunk reference](home/.config/hunk/config.toml) records the
observed automatic layout and GitHub dark theme. Neocraft has its own
Gruvcraft dark preset. For desktop terminal and editor appearance, follow
the app and client in use; the MacBook profiles are not host-wide defaults.
For T3 Code terminals, install the [shared Gruvcraft palettes and shell
helper](../../common/README.md#appearance), then merge the Gruvcraft block
from the shared zsh reference. New T3 Code terminals start with Gruvcraft
Dark. The desktop theme itself is selected in the client.

## Agent work and skills

T3 Code is the control plane. It starts and manages native **Claude Code and
Codex** for individual threads; choose the harness, model, and reasoning
effort for the task. New threads default to Claude Code with Opus at high
effort and standard speed. Leave independent harness servers off unless a
separate workflow needs one.

The coordinator stays focused on decisions, priorities, and results. Queue
substantial work as visible top-level T3 threads: repository work in its
project, cross-project host and infrastructure work in the separate non-Git
Operator project. Reuse a suitable thread for related work and isolate
concurrent repository changes in Git worktrees when needed. The Operator
acts within the development account and escalates administrative work to
the administrator.

Link personal skills individually in `~/.agents/skills/`, where Codex
discovers them. Expose the intended subset to Claude Code through individual
links in `~/.claude/skills/` that point at the `~/.agents/skills/` entries.
Verify discovery in each harness when changing it. Rex and Playwright CLI
have upstream-managed skill directories; screen-relay's skill links to its
installed package.

### Shared instructions

Follow the [shared agent guidance](../../common/agent-workflows.md) for
personality, workflow composition, and personal model usage. Both harnesses
load it from `~/.agents/instructions/`:

| File | Source |
| --- | --- |
| `soul.md`, `workflow-composition.md` | Symlinks into the skills checkout's `instructions/` directory. |
| `model-usage-policy.md` | A machine-local file. Keep it out of public repositories. |

- **Claude Code** loads the two shared files as rules:
  `~/.claude/rules/soul.md` and `~/.claude/rules/workflow-composition.md`
  link to the matching `~/.agents/instructions/` entries. Merge the
  [SessionStart and SubagentStart hooks](home/.claude/settings.json) into
  `~/.claude/settings.json`; they return the policy as additional context.
- **Codex** loads all three files through [user hooks](home/.codex/hooks.json)
  in `~/.codex/hooks.json`: SessionStart prints the shared files and the
  policy, and SubagentStart prints the policy. After adding or changing a
  hook, review and trust it with `/hooks` and check it in a fresh session.

Leave Rex's session-start hooks to Rex. Apply the personal model policy
through each harness's settings. Keep the policy text, provider mappings,
authentication, and hook trust local.

### Search

Each harness uses its native web search for ordinary searches. Both also
connect to the keyless `exa` MCP server with only `web_search_exa` and
`web_fetch_exa` enabled: merge the [Codex fragment](home/.codex/config.toml)
and register it for Claude Code at user scope with
`claude mcp add --scope user --transport http exa '<url>'`, using the same
URL. Verify both tools from each harness's `/mcp` view in the intended
runner. Use Exa for emerging tools, niche projects, alternatives, or an
independent check. Use one provider for ordinary searches, make keyless Exa
calls serially, and use native search or defer if rate-limited.

## Design and video tools

- Keep one upstream copy of Anthropic's
  [`frontend-design`](https://github.com/anthropics/skills/tree/main/skills/frontend-design),
  [Emil Kowalski's web skills](https://github.com/emilkowalski/skills)
  (including `mobile-native` for mobile web, excluding `animate-expo` and
  `write-swift`), and the complete
  [UI UX Pro Max bundle](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)
  with its Python helpers, data, and references. Use the individual
  discovery links described above.
- Use [HyperFrames Core](https://hyperframes.heygen.com/guides/skills) for
  video. `~/.local/bin/hyperframes` launches the user-local CLI with an aube
  dependency lock and Playwright's AppArmor-enabled Chromium. Update the CLI,
  lockfile, and skill pins together during machine maintenance. Keep
  dependency verification enabled and recheck a sandboxed render when the
  browser revision changes.
- Use the [Doop mise fragment](home/.config/mise/conf.d/design-tools.toml)
  for the checksum-pinned [Doop CLI](https://doop.design/docs/cli). Link the
  personal [`doop` skill](https://github.com/console-craft/skills/blob/main/skills/doop/SKILL.md)
  individually in each discovery directory. Run `doop guide` against the
  intended server; use `.doop/config.json` in projects that link a canvas.

[Self-hosted Doop](https://github.com/doop-design/doop) uses rootless
Docker Compose and embedded Postgres with a persistent data volume. Keep
it on `http://127.0.0.1:4400`; use SSH loopback forwarding or the browser
in the existing private XFCE relay for remote access. Share local Doop
links in chat using `127.0.0.1` rather than `localhost`, and use the
configured authenticated origin for CLI commands. Verified on this
setup: canvas and frame creation, live sync connection, PNG upload, and
persistence across container recreation.

Server-side PNG export works with Chromium's sandbox enabled. The Doop
service uses a seccomp profile that preserves Docker 29.10.1's defaults
and adds five rules for Chromium sandbox startup. When updating Docker,
compare the profile with the new defaults and recheck a sandboxed export.
Keep the host security policy unchanged.

Open **Doop** in XFCE to connect to the loopback server. The
user-local desktop install uses the verified official amd64 `.deb` payload
and Ubuntu's WebKitGTK runtime (`libwebkit2gtk-4.1-0`), with `bwrap` and
`xdg-dbus-proxy`. Local sign-in was verified with WebKit's sandbox enforced.
The native updater and external OAuth were not tested.

## Remote access, browsers, and desktops

- The [MacBook](../macbook/README.md) is the main remote client; mobile clients
  can also reach T3 and Rex. Tailscale provides private encrypted transport.
  Use T3 for agent work, Rex for terminals that outlive a client, and SSH or
  Zed for shell and editor work. Keep routes and access details private.
  Adapt the [shared Rex bindings](../../common/home/.config/rex/init.lua)
  to the client.
- Use T3's collaborative browser for visual development and Playwright CLI
  for repeatable test and debug sessions. On Ubuntu, the administrator uses
  T3's supported `browser setup` for its managed headless browser's AppArmor
  setup, with a separate, narrow profile for Playwright's managed Chromium and
  headless shell. The [Playwright reference](home/.playwright/cli.config.json)
  enables the Chromium sandbox. Keep Ubuntu's global user-namespace
  restrictions and Chromium's renderer sandbox on. After changes, exercise
  both T3 preview/render and Playwright from the actual service runner; verify
  the expected AppArmor scopes and renderer isolation (PID namespaces and
  seccomp).
- Screen-relay runs a persistent virtual XFCE/X11 desktop and offers
  Sway/Wayland as an on-demand user service. Neither requires a physical
  graphical login. Use relay sessions for screenshots, input, and shared
  viewing; keep viewer access private.
- T3 and Playwright cover ordinary browser work, and screen-relay covers
  ordinary desktop input. Use Vercel Labs'
  [agent-browser](https://github.com/vercel-labs/agent-browser)
  on demand for [React component internals and re-render diagnostics](https://agent-browser.dev/react).
  Use [computer-use-linux](https://github.com/agent-sh/computer-use-linux)
  alongside screen-relay for AT-SPI inspection, verified edits, and semantic
  actions in native apps that expose accessible controls. Stage a verified
  upstream release in task-local scratch with its state and any harness
  registration scoped to the task. Stop its processes and remove the scratch
  install when finished. Neither needs a global install or an always-on service.

### Remote clipboard

Keep the [shared `ff` output contract](../../common/README.md#shell-git-and-development-utilities).
Only attempt a clipboard copy in an interactive shell with stdout on a TTY.
In a local desktop shell, use `wl-copy` or `xclip` when a display and helper
are available. Over SSH or in Rex, bypass host clipboard helpers. For the
terminal fallback, load `zsh/terminfo` and require `${terminfo[Ms]-}` (the OSC 52
capability); skip the copy if it is absent. After printing the paths, check
the TTY before either clipboard path:

```zsh
[[ -o interactive && -t 1 ]] || return 0
```

For the terminal fallback:

```zsh
local encoded
if zmodload zsh/terminfo 2>/dev/null && [[ -n ${terminfo[Ms]-} ]]; then
  encoded=$(print -rn -- "$selected" | base64 -w0) || return
  printf '\033]52;c;%s\a' "$encoded"
fi
```

Terminfo indicates support; the actual client or multiplexer still has to
allow clipboard writes. Use synthetic paths and a private PTY to check bytes.

## Maintenance and recovery

### Read-only checklist

- **User units:** As the development account, check lingering and inspect
  the effective unit and activation states:

  ```sh
  loginctl show-user "$USER" -p Linger
  systemctl --user show -p Id -p LoadState -p UnitFileState -p ActiveState \
    -p SubState -p Triggers -p TriggeredBy \
    t3code.service rex.socket rex.service screen-relay-xfce.service \
    screen-relay-sway.service docker.service
  ```

  Expect `Linger=yes` and enabled, active T3, rootless Docker, persistent XFCE,
  and `rex.socket`. The socket triggers `rex.service`; the service is disabled
  for boot. Sway is static, starts on demand, and can be active while in use.
- **Runner PATH and pins:** In the actual T3 worker, run `printf '%s\n' "$PATH"`.
  To inspect an existing same-user runner by PID, use
  `grep -z '^PATH=' "/proc/$pid/environ" | tr '\0' '\n'` (report PATH only).
  From a pinned project's directory in the actual runner and a fresh
  interactive shell, check the command, owner, and version. For Node, use
  `command -v node`, `mise which node`, `mise which --plugin node`, and
  `node --version`; compare with the pin, preferably an installed version
  different from the default.
- **Rootless Docker:** In the actual runner, check `docker context show` and
  `docker context inspect "$(docker context show)" --format '{{(index .Endpoints "docker").Host}}'`.
  Check for `DOCKER_CONTEXT`, `DOCKER_HOST`, `DOCKER_CONFIG`, and explicit
  client flags, which can override saved settings. If both selection
  variables are set, check the installed CLI's resolution: `DOCKER_HOST`
  can select `default` even with a named `DOCKER_CONTEXT`. Confirm the
  effective endpoint matches the intended user socket before running
  `docker info --format '{{json .SecurityOptions}}'` to look for `name=rootless`.
  Keep endpoint values local.
- **Client acceptance:** Local unit, listener, or Serve status does not
  prove remote reachability, authentication, or working input. For authorized
  acceptance, use a separate client to exercise the intended private route
  and actual T3, Rex, SSH, browser, or desktop session. Keep connection and
  recovery details in the private runbook.

**APT.** The development account has no general administrative access.
Operator can invoke one administrator-owned, no-argument maintenance wrapper
non-interactively, only for specifically authorized runs. It requires a
successful package index refresh before upgrade, allows required new
dependencies, preserves modified dpkg and ucf configuration, and respects
APT's native locks. The grant permits no argument overrides, arbitrary sudo
or APT commands, package removals, repair, or reboot. Report lock contention,
possible service restarts or disruptions, and any reboot requirement to the
administrator. Leave repair and reboot decisions to them.

**Timeshift.** The administrator manually takes monthly full-environment
checkpoints to removable storage, including both account homes. Routine
checkpoints can run live during an idle period. For an important recovery
checkpoint, quiescing application writers is an extra precaution: finish
active work, save interactive state, and restore service availability
afterward. Verify recovery separately. Keep the backup disk independent of
normal boot and keep recovery media and snapshots private.
