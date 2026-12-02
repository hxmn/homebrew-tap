# hxmn/homebrew-tap

Homebrew formulae for my tools, installed from the prebuilt binaries each
release publishes, on macOS (Apple silicon only) and Linux (arm64 and
x86_64).

| Formula | What it is |
| --- | --- |
| [`confed`](https://github.com/hxmn/confed) | Confluence pages as Markdown files on your disk, synced like git |
| [`jired`](https://github.com/hxmn/jired) | Offline-first CLI for working with Jira issues as Markdown files |
| [`gled`](https://github.com/hxmn/gled) | Mirror GitLab projects locally and edit merge requests and issues as files |
| [`hx`](https://github.com/hxmn/hx) | Reclaim disk space: build artifacts, macOS app leftovers, duplicate files |
| [`aerospace`](https://github.com/hxmn/AeroSpace) (cask, macOS on Apple silicon) | My fork of the AeroSpace tiling window manager |

## Install

```sh
brew install hxmn/tap/confed
brew install hxmn/tap/jired
brew install hxmn/tap/gled
brew install hxmn/tap/hx
brew install --cask hxmn/tap/aerospace
```

or tap once and use the short names. Homebrew only loads formulae from a
third-party tap you have trusted:

```sh
brew tap hxmn/tap
brew trust hxmn/tap
brew install confed jired gled hx
```

All come with bash, zsh and fish completions. `brew upgrade` picks up a new
release once its formula here is updated.

`hx` cannot be installed next to `helix`, `evil-helix` or `hex`: each of them
installs a binary of the same name.

The `aerospace` cask won't install over an `/Applications/AeroSpace.app` that
came from somewhere else: remove that one first (or `brew uninstall --cask
aerospace` from another tap). The app is signed ad hoc, so grant it the
Accessibility permission again after every install or upgrade.

## Maintaining

[AGENTS.md](AGENTS.md) defines how a formula is updated to a new release
(`script/update <formula>`) and how one is added.
