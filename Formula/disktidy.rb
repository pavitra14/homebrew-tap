class Disktidy < Formula
  desc "Menu bar app that shows where your disk space went and what is safe to clear"
  homepage "https://pavitra14.github.io/DiskTidy/"
  url "https://github.com/pavitra14/DiskTidy/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "3b4969121257e86a5c28bc83784f3a326982a14ebe18ad7f621725a05676a9c9"
  license "MIT"
  head "https://github.com/pavitra14/DiskTidy.git", branch: "main"

  depends_on macos: :sequoia

  def install
    ENV["VERSION"] = version.to_s
    ENV["SWIFT_BUILD_FLAGS"] = "--disable-sandbox"
    system "./build.sh"
    prefix.install "DiskTidy.app"
    bin.install_symlink prefix/"DiskTidy.app/Contents/MacOS/disktidy-cli"
  end

  def caveats
    <<~EOS
      DiskTidy is a menu bar app. Put it in Applications and open it:
        ln -sf #{opt_prefix}/DiskTidy.app /Applications/DiskTidy.app
        open /Applications/DiskTidy.app

      Building needs Apple's command line tools (xcode-select --install).
      The command line tool is on your PATH as disktidy-cli.
    EOS
  end

  test do
    assert_match "disk usage", shell_output("#{bin}/disktidy-cli --help 2>&1")
  end
end
