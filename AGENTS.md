# Repository Guidelines

## Project Structure & Module Organization

This directory packages Raven Nightly for Steam; it is not the Raven source checkout. `compatibilitytool.vdf` registers the compatibility tool, `toolmanifest.vdf` supplies Steam Play metadata, and `wrapper.sh` prepares the prefix and launches Raven. The `raven` symlink points to the built executable at `../../../../../git/raven/build/native/raven`. Keep packaging changes here. Make application or engine changes in the linked Raven source checkout.

## Build, Test, and Development Commands

There is no build system or test suite in this packaging directory. Build Raven in its source checkout using that project's instructions, then confirm the `raven` symlink resolves to the intended executable (`readlink -f raven`). To exercise the packaging, select Raven Nightly in Steam and launch a Windows game; Steam invokes `wrapper.sh` with the requested verb and executable. Review shell syntax after wrapper edits with `sh -n wrapper.sh`.

## Coding Style & Naming Conventions

Keep shell scripts POSIX `sh` compatible, use uppercase names for environment variables, and quote paths and arguments so spaces are preserved. Retain the VDF key structure and quote string values. Use descriptive filenames and avoid committing generated binaries or game prefixes.

## Testing Guidelines

No automated tests or coverage requirements are defined here. For script-only changes, run `sh -n wrapper.sh`. For manifest changes, inspect the edited VDF structure and verify Steam still detects the tool. For launch changes, test with a disposable Steam compatibility prefix where practical.

## Commit & Pull Request Guidelines

This directory has no available Git history, so no repository-specific commit convention can be inferred. Use a short imperative commit subject, such as `Fix wrapper argument handling`. Pull requests should explain the Steam behavior affected, list the files changed, include the manual checks performed, and provide relevant logs or screenshots for visible launch issues.

## Configuration Notes

`wrapper.sh` expects Steam to set `STEAM_COMPAT_DATA_PATH`; it derives `RAVEN_PREFIX` from that value. The executable location is supplied by the `raven` symlink, so update or verify that link when the upstream build location changes. Do not place credentials or personal game data in this directory.
