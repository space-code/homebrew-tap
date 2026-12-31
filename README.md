# Homebrew Tap

[Homebrew](https://brew.sh) formulae for the tools of [space-code](https://github.com/space-code).

## Installation

```sh
brew install space-code/tap/linkctl
```

Installing by the full name also tells Homebrew to trust this formula. To update or remove it:

```sh
brew upgrade linkctl
brew uninstall linkctl
```

## Formulae

| Formula | Description |
|---------|-------------|
| [linkctl](https://github.com/space-code/linkctl) | Check and debug deep links and universal links of iOS apps |

The formulae install the binaries from GitHub Releases for macOS and Linux, on arm64 and amd64.

## Updating a Formula

The `update` workflow checks for a new release of `linkctl` every day, tests the formula with it, and pushes the change. To update right after a release, start the workflow on the [Actions page](https://github.com/space-code/homebrew-tap/actions/workflows/update.yml).

GitHub turns off scheduled workflows after 60 days without activity in a repository. Turn the workflow on again on the same page.

To update the formula by hand:

```sh
scripts/update-linkctl.sh          # the latest release
scripts/update-linkctl.sh v0.1.0   # a specific one
```
