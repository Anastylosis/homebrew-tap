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
  version "0.3.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.3.0/spolia-v0.3.0-darwin-arm64.tar.gz"
      sha256 "f44dc139814799df23c9c0721c0f28979d1aacc44bb6d131643ec7d0c263a1f1"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.3.0/spolia-v0.3.0-darwin-amd64.tar.gz"
      sha256 "381e95c40321a4d1e91bfe52b4906865148d4a8d5078171bca4fc9066e8fc20b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.3.0/spolia-v0.3.0-linux-arm64.tar.gz"
      sha256 "840b3229f753127dad91f5a1a590500172a1b52f9d3426ce69059dd8b027d179"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.3.0/spolia-v0.3.0-linux-amd64.tar.gz"
      sha256 "77a690f89280d691b7e69a7ea7c23a9ef4f4b672d346cb8f1427d3f8af333818"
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
