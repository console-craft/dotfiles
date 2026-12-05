# macOS

## Native tooling and shell startup

Use Homebrew for native packages, developer utilities, and mise. Keep the
Xcode developer tools and SDK available for native builds. Prefer arm64
toolchains on Apple Silicon. Verify the actual Homebrew prefix before adapting
the [login shell](home/.zprofile) and [tool paths](home/.config/shell/toolchain-path.sh);
these references use the Apple Silicon prefix.

Use `.zshenv` for quiet PATH setup, including mise shims for shells without
a prompt. Reapply the intended path order in `.zprofile` after Homebrew
shell initialization. A [Bash startup fragment](home/.bashrc) makes the same
paths available to Bash when Bash reads that file. Keep interactive mise
activation in `.zshrc`. The PATH helper filters inherited paths from former
nvm, Bun, standalone pnpm, and Vite+ installs so they cannot fill gaps in the
active toolchain. GUI apps and direct command runners can inherit a different
environment. Verify them directly after changes.

## Desktop

[AeroSpace](home/.config/aerospace/aerospace.toml) tiles windows on workspaces
`A S D F 1 2 3 4`, uses Command–Option navigation, and starts SketchyBar
and JankyBorders. The launcher script opens a new WezTerm window.
[SketchyBar](home/.config/sketchybar/sketchybarrc) tracks workspace and
front-app changes and shows clock, volume, battery, CPU, memory, and free
space on the writable Data volume. It uses JetBrainsMono Nerd Font.
Create the battery item before subscribing it to wake and power-source
events. After a reload, use `sketchybar --query battery` to check the event mask
and confirm that a power-source change refreshes the label.

[Karabiner](home/.config/karabiner/karabiner.json) provides the matching
window and keyboard conventions. Caps Lock acts as Control when held and
Escape when tapped. Left Command acts as Command–Option while right Command
remains Command. Karabiner sends Command for the
[shared GUI editing shortcuts](../../common/README.md#keyboard-editing).
Rex and WezTerm own their terminal bindings. The built-in Terminal app also
keeps native Ctrl+Z.

- **Zed** owns both sides of the focus switch in its native keymap. Apply the
  terminal and editor bindings alongside the Karabiner exception.
- **Codex Desktop** uses Karabiner's focused accessibility role and title.
  The terminal clipboard rule matches an `AXTextField` titled `Terminal input`.
  The plain Ctrl keys pass through as Ctrl when the title is missing, blank,
  or identifies the terminal. Check the composer and terminal values in
  EventViewer → Variables when applying the rules or after an app update.
- **T3 Code** uses Ctrl+Shift+A/C/X/V/Z for its native editing actions across
  the app, while plain Ctrl reaches the terminal. The composer and terminal
  expose the same focus values to Karabiner on the tested build, so the
  shifted shortcuts also apply in the composer.

Review the selected profile, keyboard layout, app exceptions, and
Accessibility permissions locally. Merge the rules into the profile in use
and preserve app-managed and device-specific settings.

Keep the desktop helper scripts executable. Verify app paths, key routing,
workspace changes, and bar updates through the live apps when applying.

## Utility packages

Use Homebrew for CLI tools such as bat, btop, eza, fastfetch, fd, fzf, gh,
hunk, jq, ripgrep, and zoxide. Keep native build tools such as Ninja and
pkg-config where projects need them. Keep Go development helpers such as
gopls and Delve usable with the active Go toolchain. Leave dependencies
under their owning packages.
