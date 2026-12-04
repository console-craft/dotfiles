# Linux

Use the distribution's package manager for native tools and libraries. Inspect
PATH, login startup, and the actual owners of Python, Rust, and project
runtimes before choosing which common preferences to apply. On Debian-family
systems, the packaged commands for bat and fd may be named `batcat` and
`fdfind`. The shared shell reference expects `bat` and `fd`; check whether
local wrappers or links already provide those names before adding anything.

For Zsh with mise, uv, and rustup, the [early PATH reference](home/.zshenv)
makes the account's tools visible without an interactive prompt. Adjust its
path order and directories for the actual installation. It only configures
Zsh. A service, GUI app, direct executable, or non-interactive Bash runner
needs the intended PATH from its launcher or service configuration. Use
interactive startup for completion and prompt setup, and verify resolution
and project pins from the actual runner as well as a fresh shell.

Check the terminal and clipboard context. Use icon-free eza output on
`TERM=linux`. The shared zsh file can use `wl-copy` on Wayland, `xclip`
on X11, or `clip.exe` where WSL exposes the Windows clipboard. Over SSH or
without a clipboard helper, `ff` still prints the selected paths. Verify
interactive and non-interactive shells separately.

Read the role guidance for the [ThinkPad](../../machines/thinkpad/README.md)
or [work WSL](../../machines/work-wsl/README.md) before adapting Linux settings.
