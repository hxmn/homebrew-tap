# AGENTS.md

The Homebrew tap `hxmn/tap`: one formula per tool in `Formula/`, each
installing the prebuilt binary its GitHub release carries, and one cask in
`Casks/` for a macOS app. Nothing is built here.

| Formula | Source repository | Releases when |
| --- | --- | --- |
| `confed` | [hxmn/confed](https://github.com/hxmn/confed) | a `v*` tag is pushed |
| `jired` | [hxmn/jired](https://github.com/hxmn/jired) | every push to `main` |
| `gled` | [hxmn/gled](https://github.com/hxmn/gled) | a push to `main` that bumps the version |
| `hx` | [hxmn/hx](https://github.com/hxmn/hx) | a `v*` tag is pushed |
| `aerospace` (cask) | [hxmn/AeroSpace](https://github.com/hxmn/AeroSpace) | a `v*` tag is pushed |

## The archives a formula expects

Each release's workflow publishes, per target, an archive
`<name>-v<version>-<target>.tar.gz` holding the binary at
`<name>-v<version>-<target>/<name>`, plus `<archive>.sha256`. A formula uses
three; Intel Macs are not supported:

| Homebrew platform | Target |
| --- | --- |
| macOS, Apple silicon | `aarch64-apple-darwin` |
| Linux, arm64 | `aarch64-unknown-linux-musl` |
| Linux, x86_64 | `x86_64-unknown-linux-musl` |

Linux uses the static musl builds, not the glibc ones, so a formula works on any
distribution Homebrew runs on. A formula installs the binary and generates
bash, zsh and fish completions from `<name> completion <shell>` (gled spells
it `completions`). Its test checks that `<name> --version` names the formula's
version.

## The AeroSpace cask

`Casks/aerospace.rb` installs the fork of AeroSpace in hxmn/AeroSpace. Its
release workflow (`.github/workflows/release.yml` there) publishes
`AeroSpace-v<version>.zip`, holding `AeroSpace-v<version>/AeroSpace.app`,
`bin/aerospace`, `shell-completion/` and `manpage/`, plus
`AeroSpace-v<version>.zip.sha256`. The app is universal, so there is one
archive, but the cask installs it on Apple silicon only, like the formulae.
It is signed ad hoc rather than notarized: the cask strips the quarantine
attribute, and every upgrade needs the Accessibility permission granted
again.

A cask is updated like a formula below, with `--cask` added to the `brew`
commands and `Casks/` in place of `Formula/`. `script/update aerospace`
rewrites its `version` and `sha256`.

## Updating a formula to a new release

1. Wait for the release workflow in the source repository to finish. The
   release appears before its archives do (jired uploads them after tagging),
   and a platform that failed to build has no archive.

   ```sh
   gh run list -R hxmn/<name> -w Release -L 1
   gh release view v<version> -R hxmn/<name> --json assets -q '.assets[].name'
   ```

2. Rewrite the formula. With no version it takes the latest release:

   ```sh
   script/update <name> [<version>]
   ```

   It rewrites the version in every archive URL, the only place a formula
   spells it, and replaces each `sha256` with the value from that target's
   `.sha256` file. It fails, changing nothing, when an archive the formula
   needs is missing. Do not work around that by dropping the platform
   or reusing an old checksum. Re-run the failed job in the source repository
   instead.

3. Check it. `brew` reads the tap's own clone at `$(brew --repo hxmn/tap)`, not
   this checkout, so commit first (step 4) and pull it there. If the tap is not
   installed yet, run `brew tap hxmn/tap "$PWD"` once. Homebrew refuses to load
   formulae from a tap it has not been told to trust, so also run
   `brew trust hxmn/tap` once.

   ```sh
   git -C "$(brew --repo hxmn/tap)" pull --ff-only
   brew style Formula/<name>.rb
   brew audit --strict hxmn/tap/<name>
   brew reinstall hxmn/tap/<name>
   brew test hxmn/tap/<name>
   ```

   `brew reinstall` downloads the archive for this machine and verifies its
   checksum. The checksums of the other two platforms are verified only by
   coming from the release's own `.sha256` files, so never type them by hand.

4. Commit only that formula, one commit per formula and version:

   ```
   <name> <version>
   ```

   Then, once step 3 passes, push to `main`. Users get it on their next `brew update`.

`brew livecheck --tap hxmn/tap` lists the formulae that are behind their
latest release.

## Adding a formula

Copy an existing formula and change the class name, `desc`, `homepage` and every
`<name>` in the URLs. The tool's release workflow must publish the three archives
above, with the same names and `.sha256` files: `script/update` relies on them.
Add a row to both tables here and to `README.md`, then run `script/update` and
step 3 above.

## Rules

- `desc` follows `brew audit`: no leading article, no tool name, under 80
  characters.
- Never edit a `sha256` by hand, and never change the version in a URL without
  its checksum. `script/update` does both together.
- Never force-push `main`. Taps are cloned by users and `brew update` pulls them.
