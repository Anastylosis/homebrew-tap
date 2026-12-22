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
  version "0.6.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.6.1/spolia-v0.6.1-darwin-arm64.tar.gz"
      sha256 "6047cf45b27926127700125fe630befc00428be699a727f63205bfbc84f89fd1"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.6.1/spolia-v0.6.1-darwin-amd64.tar.gz"
      sha256 "eb8b6623946cbcd1c37a660added129c4ea7036b35a1aadf8a8a1e4bf93bfd05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.6.1/spolia-v0.6.1-linux-arm64.tar.gz"
      sha256 "9a603b4884fd236cb2a75d77fb9e22daef681b3045afa9a6490a850cba7a2c80"
    end
    on_intel do
      url "https://github.com/Anastylosis/Spolia/releases/download/v0.6.1/spolia-v0.6.1-linux-amd64.tar.gz"
      sha256 "d25d6fcbaec56ae4e3b50335cef57a538f8c20ed282cb986a747030af287f168"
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
