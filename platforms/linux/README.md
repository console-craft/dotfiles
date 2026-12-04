# Linux

Use the distribution's package manager for native tools and libraries. Inspect
PATH, login startup, and the actual owners of Python, Rust, and project
runtimes before choosing which common preferences to apply. The macOS
Homebrew startup and desktop files apply to macOS.

Check the terminal and clipboard context. Use icon-free eza output on
`TERM=linux`. The shared zsh file can use `wl-copy` on Wayland, `xclip`
on X11, or `clip.exe` where WSL exposes the Windows clipboard. Over SSH or
without a clipboard helper, `ff` still prints the selected paths. Verify
interactive and non-interactive shells separately.

Read the role guidance for the [ThinkPad](../../machines/thinkpad/README.md)
or [work WSL](../../machines/work-wsl/README.md) before adapting Linux settings.
