# Linux

Use the distribution's package manager for native tools and libraries and
follow the [common tool ownership](../../common/README.md#tool-ownership)
for development runtimes. Inspect PATH, login startup, and existing tool
owners before changing them. On Debian-family systems, the packaged commands
may be named `batcat` and `fdfind`. The shared shell reference expects `bat`
and `fd`; check for existing wrappers or links before adding them.

For Zsh with mise, uv, and rustup, the [early PATH reference](home/.zshenv)
makes the account's tools visible without an interactive prompt. Adjust its
path order and directories for the actual installation. It only configures
Zsh. A service, GUI app, direct executable, or non-interactive Bash runner
needs the intended PATH from its launcher or service configuration. Use
interactive startup for completion and prompt setup, and verify resolution
and project pins from the actual runner as well as a fresh shell.

Check the terminal and clipboard context. Use icon-free eza output on
`TERM=linux`. The shared zsh file can use `wl-copy` on Wayland, `xclip`
on X11, or `clip.exe` where WSL exposes the Windows clipboard. Without a
clipboard helper, `ff` still prints the selected paths. The
[ThinkPad uses OSC 52](../../machines/thinkpad/README.md#remote-clipboard)
for terminal clipboard transport. Verify direct terminal output as well as
file redirection, pipelines, and command substitution.

Read the role guidance for the [ThinkPad](../../machines/thinkpad/README.md)
or [work WSL](../../machines/work-wsl/README.md) before adapting Linux settings.
