cask "disktidy" do
  version "0.2.0"
  sha256 "3b4969121257e86a5c28bc83784f3a326982a14ebe18ad7f621725a05676a9c9"

  url "https://github.com/pavitra14/DiskTidy/archive/refs/tags/v#{version}.tar.gz",
      verified: "github.com/pavitra14/DiskTidy/"
  name "DiskTidy"
  desc "Menu bar app that shows where your disk space went and what is safe to clear"
  homepage "https://pavitra14.github.io/DiskTidy/"

  depends_on macos: ">= :sequoia"

  # There is no signed download yet, so the app is built from source on this Mac.
  # Needs Apple's command line tools (xcode-select --install).
  preflight do
    system_command "/bin/bash",
                   args:  ["build.sh"],
                   chdir: "#{staged_path}/DiskTidy-#{version}",
                   env:   { "VERSION" => version.to_s }
  end

  app "DiskTidy-#{version}/DiskTidy.app"
  binary "#{appdir}/DiskTidy.app/Contents/MacOS/disktidy-cli"

  zap trash: [
    "~/Library/Application Support/DiskTidy",
    "~/Library/Preferences/dev.pavitra.DiskTidy.plist",
  ]
end
