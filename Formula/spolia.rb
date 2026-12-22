# Template for the Homebrew formula. The release workflow renders this into
# Anastylosis/homebrew-tap as Formula/spolia.rb, substituting VERSION and
# the four __SHA256_*__ placeholders with the checksums from the release's
# SHA256SUMS.
#
# Binary, not source: the release already publishes darwin and linux
# tarballs, so an install is a download and an extract. A source formula
# would make every user build with a Go toolchain they may not have.
#
# Keep this file and the workflow's placeholder list in step — the render step
# fails loudly on a leftover placeholder rather than shipping a formula that
# cannot compute a checksum.
class Spolia < Formula
  desc "Downloads whole albums from file hosts and archives creator pages, with resume"
  homepage "https://github.com/Anastylosis/Spolia"
  # Explicit on purpose. Homebrew's URL scan reads
  # spolia-v0.3.0-darwin-arm64.tar.gz as version "64" on macOS (it takes
  # the trailing number), so without this line `brew test` compares against
  # 64. On Linux the amd64 URL scans correctly, which makes `brew audit` call
  # the line redundant there — the tap's CI runs audit with --except=version
  # for exactly this reason.
  version "0.6.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.6.0/spolia-v0.6.0-darwin-arm64.tar.gz"
      sha256 "8176392039208cadbbbf12b639bbea11512b6a0366b9d033ff5430ddd67ffecb"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.6.0/spolia-v0.6.0-darwin-amd64.tar.gz"
      sha256 "f4fc3e2e3c095b643fbbd1f22ed826ff2821c03804cf130ea52c93602dc272ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.6.0/spolia-v0.6.0-linux-arm64.tar.gz"
      sha256 "b822f2d9c01e72d06d3446399f5c44f843954a06c85710c9f0eb88b255e7a108"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.6.0/spolia-v0.6.0-linux-amd64.tar.gz"
      sha256 "1b7c3376ee9fac53260122a042501043927bb85b40269910ffc69a1a1f3d333f"
    end
  end

  def install
    bin.install "spolia"
    generate_completions_from_executable(bin/"spolia", "completion")
  end

  test do
    # Offline on purpose: Homebrew's CI sandbox has no network, so the test
    # only asks for help and the version.
    assert_match "album", shell_output("#{bin}/spolia --help")
    assert_match version.to_s, shell_output("#{bin}/spolia --version")
  end
end
