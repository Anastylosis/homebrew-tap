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
  version "0.6.2"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.6.2/spolia-v0.6.2-darwin-arm64.tar.gz"
      sha256 "162ef4ffcfc36ac91b3da112d600aa1ba9b71a7569382c25927e6734e843b4fc"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.6.2/spolia-v0.6.2-darwin-amd64.tar.gz"
      sha256 "48723dc1756bab981c3454e5cf129c4227d49b05ff629b704bfcad932e7a06a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.6.2/spolia-v0.6.2-linux-arm64.tar.gz"
      sha256 "d829653c9e7d896e332a5b39990bd085d254cb7deea5a03ce816451b98c19248"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.6.2/spolia-v0.6.2-linux-amd64.tar.gz"
      sha256 "c0a88b7e7dd84853578756f24073ee385f7af9756d09bef355d4354076b82d4b"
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
