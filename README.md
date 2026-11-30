# Homebrew tap for DiskTidy

```bash
brew install --cask pavitra14/tap/disktidy
```

That builds [DiskTidy](https://github.com/pavitra14/DiskTidy) on your Mac and installs it into Applications, so Spotlight and Launchpad find it. It also puts `disktidy-cli` on your PATH.

It builds from source because there is no signed download yet. You need macOS 15 or later and Apple's command line tools (`xcode-select --install`).

Update with `brew upgrade --cask disktidy`. Remove with `brew uninstall --cask disktidy`.
