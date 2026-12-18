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
  version "0.5.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.5.0/spolia-v0.5.0-darwin-arm64.tar.gz"
      sha256 "56ed36fa54ca9b90cd9a2d7effdac1392821e652baa98b4191887a0d5e24d180"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.5.0/spolia-v0.5.0-darwin-amd64.tar.gz"
      sha256 "96f08b432da230c7194ca056d1cdc485c31a8d57fb38834921802760414c0171"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.5.0/spolia-v0.5.0-linux-arm64.tar.gz"
      sha256 "b50622f23dea6fadcb95c1ed3881758ef008f96e2bf4975bba99bc47a2a295a8"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.5.0/spolia-v0.5.0-linux-amd64.tar.gz"
      sha256 "a30b76019a95b8402a87cf9d458bc94f32a214e7fe9f2642cef5909354d9593e"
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
