# Homebrew tap for DiskTidy

```bash
brew install --cask pavitra14/tap/disktidy
```

This installs [DiskTidy](https://github.com/pavitra14/DiskTidy) into Applications, so Spotlight and Launchpad find it, and puts `disktidy-cli` on your PATH. It runs on macOS 15 or later, on Apple Silicon and Intel. You don't need Xcode.

Update with `brew upgrade --cask disktidy`. Remove with `brew uninstall --cask disktidy`.

## Security

DiskTidy isn't signed with an Apple Developer ID or notarized yet, because that needs Apple's paid developer account. Normally macOS would block an app like that on first launch. The cask clears the download quarantine flag from `DiskTidy.app` (and nothing else), so Gatekeeper's first-launch check doesn't run for it. That means you are trusting this repository and its build instead of Apple's scan.

What backs that up:

- Homebrew checks the zip's sha256, pinned in the cask, before installing anything.
- The zip is built from the tagged source by GitHub Actions, and you can check it came from there: `gh attestation verify DiskTidy-<version>.zip --repo pavitra14/DiskTidy`.
- The app is open source: [pavitra14/DiskTidy](https://github.com/pavitra14/DiskTidy).

If you'd rather keep Gatekeeper's check, download the zip from the [releases page](https://github.com/pavitra14/DiskTidy/releases) and open the app yourself: macOS will block it, and you can allow it in System Settings, then Privacy & Security, then Open Anyway. The quarantine step goes away once the app is notarized.
