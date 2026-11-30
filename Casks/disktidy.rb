cask "disktidy" do
  version "0.0.0"
  sha256 "8292497748aeb855f6c8f04eff5e344555245b31aae20a045aaf60c7857e91ad"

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
