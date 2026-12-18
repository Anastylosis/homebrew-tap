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
  version "0.4.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.4.0/spolia-v0.4.0-darwin-arm64.tar.gz"
      sha256 "8696a2905f0354d60e9efaec7d90e60150c2e7af80f8d14c38b309d8e115527b"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.4.0/spolia-v0.4.0-darwin-amd64.tar.gz"
      sha256 "e0530f7a382edf96fa61a79bf79e279a70fcd2bb065b28ffaba86f9b0088b428"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.4.0/spolia-v0.4.0-linux-arm64.tar.gz"
      sha256 "49a8bc1abaf8bcb138058f5e00251e8e1a32b6af0fb31f7eb4ea06c262c454d7"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.4.0/spolia-v0.4.0-linux-amd64.tar.gz"
      sha256 "d4ede5d3ae36cbff861db9bc5e6bc9032c8ac8cac5e90f32e4b095f0b3d65512"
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
