# Working with these dotfiles

Use the requested workflow and confirm the target machine and scope from the
task and available evidence. Read [README.md](README.md), then the applicable
common, platform, and machine guidance. These are decision aids. Apply
judgment to each setting, including when a machine role calls for a different
tool or owner. Preserve the [legacy layout](https://github.com/console-craft/dotfiles/tree/legacy-dotfiles)
and the existing work WSL symlinks until a separate environment migration is
authorized.

Docs and references describe the current or intended state. Leave history,
change logs, and rollout narratives to Git, pull requests, and threads.

## Audit

1. Inspect the active configuration sources, symlink destinations, package
   owners, command resolution, and in-scope shell and agent entry points.
   Check the effective behavior as well as file contents. Keep the audit
   read-only.
   For a project with an installed tool version that differs from the machine
   default, run the tool's version command from the project directory in both
   a fresh interactive shell and the actual agent runner. Compare the resolved
   command and reported version with the project's pin. Record any path that
   bypasses the pin or any runner you could not exercise.
2. Compare with applicable guidance. Distinguish intentional role-specific
   differences, unwanted drift such as command shadowing or broken links, and
   discrepancies whose intent is unclear. Treat expected local paths, account
   selection, app-managed settings, and project pins as local context.
3. Report meaningful findings with evidence and user impact. Identify what
   you could verify and what needs inspection on the target machine.

## Apply

1. Check the target paths, current owners, and symlinks before editing. Review
   existing config and any app-managed sections. If the task requires replacing
   a file or link, preserve a rollback path before making the change.
2. Merge only the relevant settings using the tool's normal configuration
   mechanism. Use ordinary machine-local files for dotfiles references.
   Preserve app-managed sections and use the app's settings interface when it
   owns the file. Keep personal skill links and the Neocraft link under their
   separately documented ownership.
3. Verify with a native parser or config command where available, then exercise
   the affected behavior through the normal entry point. For toolchain
   changes, check owner and version in both a fresh interactive shell and the
   actual non-interactive or agent runner, including project version selection.
   Record intentional deviations and any checks you could not run.

## Capture

1. Confirm that the local change was intentional and that its behavior is
   useful. Capture the smallest durable preference at the narrowest applicable
   layer. Promote it only when evidence supports the broader scope.
2. Prefer native config fragments or references for settings people can reuse.
   Use prose for ownership, optional dependencies, private inputs, and
   verification. Record a version constraint only when compatibility requires
   it. Keep application state, caches, histories, and generated defaults local.
3. Review the proposed files and Git diff for credentials, personal identities,
   private hosts and addresses, connection records, and employer information.
   Remove sensitive values and context before staging. Keep skill source and
   Neocraft implementation in their owning repositories. Verify the reference
   with the relevant parser or tool without applying it to the live machine.
