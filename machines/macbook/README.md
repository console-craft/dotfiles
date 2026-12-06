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
| uv | Python interpreters and Python tools. Use a local default supported by the machine's tools and honor the interpreters selected by projects. Keep the isolated `pynvim` tool and its `pynvim-python` entry point on PATH. |
| rustup | Rust and Cargo. This Mac installs the rustup launcher through Homebrew and gives its proxies precedence in the shell. |
| Application or upstream installer | Codex, T3 Code, Rex, Zed, WezTerm, Tailscale, Docker Desktop, and their app-managed settings and updates. |

The [mise reference](home/.config/mise/config.toml) records the package
manager backend and version-file support. Keep the npm backend for pnpm:
it is the tested path with release verification enabled. Honor
project declarations and leave Vite+ project-local. Keep the direct Neocraft
configuration symlink. Mise supplies Neovim and the npm `neovim` package's
`neovim-node-host`. Neovim discovers that host and uv's `pynvim-python` through
PATH. Check both launchers in the environment that starts the editor, then
run `:checkhealth vim.provider`. Mermaid preview is optional and requires a
separate renderer when needed.

## Appearance and review

Use Hunk for interactive Git paging and split review. The [local Git
reference](home/.gitconfig) contains the Hunk settings to merge with common
Git preferences when Hunk is available, including the MacBook's expanded
diff context.
The [WezTerm profile](home/.wezterm.lua) reads the [shared Gruvcraft
palettes](../../common/README.md#appearance) and follows the Mac’s light or
dark appearance. Install those same files in Rex through **Settings →
Themes → Import Theme**. Select **Gruvcraft Light** for light mode and
**Gruvcraft Dark** for dark mode. Under **Settings → Interface → Panes →
Customize panes**, enable **Highlight active pane edges** and set
**Highlight color** to **Blue** so the border follows the selected palette.

The [Zed profile](home/.config/zed/settings.json) follows system appearance
with Gruvcraft Light Soft and Dark Soft. [Hunk](home/.config/hunk/config.toml)
uses its own Gruvcraft theme. Apply the [T3 Code theme
import](../../common/README.md#appearance) in that app’s Appearance settings.
The [MacBook home references](home) also include btop and Fastfetch display
settings.

## Keyboard shortcuts

Apply the [macOS Karabiner rules](../../platforms/macos/README.md#desktop)
alongside the [Zed keymap](home/.config/zed/keymap.json). Zed handles editing
in the editor and terminal through their native contexts, with additional
bindings for project items and Markdown copy. The
[shared Rex bindings](../../common/home/.config/rex/init.lua) and the
[WezTerm profile](home/.wezterm.lua) already provide Ctrl+Shift+C/V.

When applying, switch between the editor or composer and terminal with
both panes open in Zed, Codex Desktop, and T3 Code. Test clipboard shortcuts
and check Ctrl+Z in a disposable local foreground job. Use Ctrl+Shift+Z for
Undo in the T3 Code composer.

## Standalone Codex

Use Codex Desktop and the standalone CLI for local work. Apply the
[shared agent guidance](../../common/agent-workflows.md) through Codex's
native global `~/.codex/AGENTS.md`. Adapt the canonical personality and
workflow instructions into concise global guidance with the MacBook role
and its model policy. Consult the canonical sources when revising it.
Keep project-specific instructions with their projects.

Merge the [native model defaults](home/.codex/config.toml) into the local
`~/.codex/config.toml`. Verify the effective model, reasoning effort, speed,
and loaded instructions in a fresh session. The MacBook is the secondary
development workstation for native macOS, Apple Silicon, computer use, and
independent tasks. Persistent multi-harness orchestration lives on the ThinkPad.

Codex Desktop can launch direct commands with concrete runtime directories
ahead of the mise shims. Use `mise exec -- <command>` from the project directory
for mise-managed tools in that runner. Check the command's reported version
against the project pin from the same runner. Where you control the runner's
PATH, prefer mise shims ahead of concrete runtime directories.

Symlink personal skill directories individually into `~/.agents/skills`.
Install Superpowers through the official Codex marketplace and Ponytail
through its upstream marketplace. Use `rex skill setup --agent codex` and
`playwright-cli install --skills=agents --global` for their upstream-managed
skills. For Codex outside a Rex terminal, expose the signed CLI shipped in
`Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex` on PATH. This Mac
uses a link at `~/.local/bin/rex`. Check command resolution and run
`rex skill show` from the Codex runner.

Preserve Desktop's app-managed integrations, MCP settings, and
permissions. Keep the shell's private environment loader local. Use the
Desktop's built-in browser or Chrome integration and native macOS computer use
for interactive work where available.
Use Playwright CLI for repeatable browser checks. Verify capabilities in the
intended surface since Desktop and standalone CLI tool availability can differ.

### Hook maintenance

Use Codex's hook review interface (`/hooks` in the CLI) to inspect the
effective user, trusted-project, and plugin hooks. Check what each handler does, which surface
loads it, and whether its timeout fits the job. Remove stale or proven duplicate
handlers. Keep upstream and app-managed lifecycle hooks with their owning
integration. Review new or changed commands through Codex's native trust
controls and verify the relevant hook in a fresh session. Keep installed hook
definitions and trust decisions local to the owning app or plugin.

### Remote work

The MacBook acts as the client for the [ThinkPad](../thinkpad/README.md).
Use Tailscale for private reachability, T3 Code for remote agent work, Rex for
persistent terminals, and SSH or Zed for shell and editor work. Select OpenCode,
Codex, or Claude Code in T3 for the work at hand. Keep connection details in
their owning app or private settings. For a local audit, check command
ownership in a fresh shell and the actual Codex runner, build a small native
target, and verify Neovim's providers. Check remote access against the intended
project when the task calls for it. Keep local Docker optional for work that
needs containers.
