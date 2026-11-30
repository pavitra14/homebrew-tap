# Homebrew tap for DiskTidy

```bash
brew install pavitra14/tap/disktidy
ln -sf "$(brew --prefix)/opt/disktidy/DiskTidy.app" /Applications/DiskTidy.app
open /Applications/DiskTidy.app
```

[DiskTidy](https://github.com/pavitra14/DiskTidy) is built from source on your Mac, so it needs Apple's command line tools (`xcode-select --install`) and macOS 15 or later. There is no prebuilt download until the app is signed and notarized.

Update with `brew upgrade disktidy`. Remove with `brew uninstall disktidy` and `rm /Applications/DiskTidy.app`.
