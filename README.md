# hxmn/homebrew-taps

Homebrew formulae for my tools, installed from the prebuilt binaries each
release publishes, on macOS (Apple silicon and Intel) and Linux (arm64 and
x86_64).

| Formula | What it is |
| --- | --- |
| [`confed`](https://github.com/hxmn/confed) | Confluence pages as Markdown files on your disk, synced like git |
| [`jired`](https://github.com/hxmn/jired) | Offline-first CLI for working with Jira issues as Markdown files |
| [`gled`](https://github.com/hxmn/gled) | Mirror GitLab projects locally and edit merge requests and issues as files |

## Install

```sh
brew install hxmn/taps/confed
brew install hxmn/taps/jired
brew install hxmn/taps/gled
```

or tap once and use the short names. Homebrew only loads formulae from a
third-party tap you have trusted:

```sh
brew tap hxmn/taps
brew trust hxmn/taps
brew install confed jired gled
```

All come with bash, zsh and fish completions. `brew upgrade` picks up a new
release once its formula here is updated.

## Maintaining

[AGENTS.md](AGENTS.md) defines how a formula is updated to a new release
(`script/update <formula>`) and how one is added.
