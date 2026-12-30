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
  version "0.7.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.7.0/spolia-v0.7.0-darwin-arm64.tar.gz"
      sha256 "caaf6df238863db2543c109ff630e2de275977d3a4a876405d45010ab7bb2c9e"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.7.0/spolia-v0.7.0-darwin-amd64.tar.gz"
      sha256 "5658cbe303dd04f03522fe0be50f5ae4729a1ad0c7d4d71bc4f69f1bd84c8640"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.7.0/spolia-v0.7.0-linux-arm64.tar.gz"
      sha256 "3814ffe6190addb4c2ff65506b128454b87de44a38b10bd1c670fe0a350efd5c"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.7.0/spolia-v0.7.0-linux-amd64.tar.gz"
      sha256 "02c677c52e475e7586a1ac1e5bd0a10d901300d466e641ec2c123711211d412d"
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
