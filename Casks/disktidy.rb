cask "disktidy" do
  version "0.3.0"
  sha256 "a8f029bb5b8daed94fc059276bf29cb49f0dbd1cdc13baed12faacbd9ae90792"

  url "https://github.com/pavitra14/DiskTidy/releases/download/v#{version}/DiskTidy-#{version}.zip",
      verified: "github.com/pavitra14/DiskTidy/"
  name "DiskTidy"
  desc "Menu bar app that shows where your disk space went and what is safe to clear"
  homepage "https://pavitra14.github.io/DiskTidy/"

  depends_on macos: ">= :sequoia"

  app "DiskTidy.app"
  binary "#{appdir}/DiskTidy.app/Contents/MacOS/disktidy-cli"

  # DiskTidy is not signed with an Apple Developer ID or notarized yet, so macOS would block
  # it on first launch. This clears the download quarantine flag from DiskTidy.app only.
  # The zip's sha256 above is checked by Homebrew before anything is installed, and the
  # build can be verified with: gh attestation verify DiskTidy-#{version}.zip --repo pavitra14/DiskTidy
  # (0.3.0 was built locally and has no attestation; releases built by GitHub Actions do.)
  # Remove this step once the app is notarized.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/DiskTidy.app"]
  end

  zap trash: [
    "~/Library/Application Support/DiskTidy",
    "~/Library/Preferences/dev.pavitra.DiskTidy.plist",
  ]
end
